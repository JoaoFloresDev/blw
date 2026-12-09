// entitlement-gate: covers lib/providers/premium_provider.dart lib/services/transaction_validity.dart lib/services/purchase_service.dart lib/services/storage_service.dart
// entitlement-gate: cases a b c d e
//
// Release gate "assinante nunca perde premium" (João 09/12/2026): a paying
// subscriber never loses premium, a refund or an expired subscription never
// grants it. scripts/verify/checks/entitlement_gate.py blocks the release
// unless this file passes on the code being shipped.
//
//   (a) active subscription → premium
//   (b) offline / StoreKit error on launch with stored premium → stays premium
//   (c) refunded / revoked → no premium
//   (d) expired beyond the grace period → no premium
//   (e) grace period / billing retry → stays premium
//
// Grandfathering (RULES "Entitlement", spec/storekit-extensions.md rule 4):
// this app never downgrades a premium flag already stored on the device, so
// (c) and (d) mean "never granted", and a stored flag survives any replay.
import 'dart:async';
import 'dart:convert';

import 'package:blw/providers/premium_provider.dart';
import 'package:blw/services/purchase_service.dart';
import 'package:blw/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MARK: - Test doubles

class _Store extends PurchaseService {
  _Store({
    this.available = true,
    this.failLoad = false,
    this.failRestore = false,
    this.storeKit2 = true,
  }) : super.forTesting();

  final bool available;
  final bool storeKit2;
  final bool failLoad;
  final bool failRestore;

  /// What StoreKit 2 answers to a restore: Transaction.currentEntitlements.
  List<PurchaseDetails> currentEntitlements = [];

  final StreamController<List<PurchaseDetails>> controller =
      StreamController<List<PurchaseDetails>>.broadcast();
  final List<PurchaseDetails> completed = [];

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => controller.stream;

  @override
  Future<bool> isAvailable() async => available;

  @override
  bool get restoreListsCurrentEntitlements => storeKit2;

  @override
  Future<List<ProductDetails>> loadProducts() async {
    if (failLoad) throw Exception('offline');
    return const [];
  }

  @override
  Future<void> buy(ProductDetails product) async {}

  @override
  Future<void> restore() async {
    if (failRestore) throw Exception('offline');
    if (currentEntitlements.isNotEmpty) controller.add(currentEntitlements);
  }

  @override
  Future<void> complete(PurchaseDetails purchase) async =>
      completed.add(purchase);
}

/// A StoreKit 2 transaction as the plugin delivers it: jsonRepresentation in
/// localVerificationData. `purchased` = Transaction.updates, `restored` =
/// Transaction.currentEntitlements (in_app_purchase_storekit SK2 restore).
PurchaseDetails _tx({
  required DateTime expires,
  PurchaseStatus status = PurchaseStatus.purchased,
  String productId = PurchaseService.yearlyId,
  DateTime? revoked,
}) {
  final json = jsonEncode({
    'productId': productId,
    'expiresDate': expires.millisecondsSinceEpoch,
    if (revoked != null) 'revocationDate': revoked.millisecondsSinceEpoch,
  });
  return PurchaseDetails(
    productID: productId,
    purchaseID: '${expires.millisecondsSinceEpoch}',
    verificationData: PurchaseVerificationData(
      localVerificationData: json,
      serverVerificationData: '',
      source: 'app_store',
    ),
    transactionDate: '0',
    status: status,
  );
}

PurchaseDetails _failed() => PurchaseDetails(
  productID: PurchaseService.yearlyId,
  purchaseID: null,
  verificationData: PurchaseVerificationData(
    localVerificationData: '',
    serverVerificationData: '',
    source: 'app_store',
  ),
  transactionDate: null,
  status: PurchaseStatus.error,
);

Future<PremiumProvider> _launch(_Store store, {bool stored = false}) async {
  SharedPreferences.setMockInitialValues({'is_premium': stored});
  final premium = PremiumProvider(service: store);
  await _settle();
  return premium;
}

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 30));

// MARK: - Tests

void main() {
  final now = DateTime.now();
  final future = now.add(const Duration(days: 300));
  final lapsed = now.subtract(const Duration(days: 40));
  // Renewal failed 2 days ago: Apple keeps access during the grace period,
  // the transaction's expiresDate stays the old one.
  final inGrace = now.subtract(const Duration(days: 2));

  group('(a) active subscription → premium', () {
    test('renewal on Transaction.updates unlocks', () async {
      final store = _Store();
      final premium = await _launch(store);
      store.controller.add([_tx(expires: future)]);
      await _settle();
      expect(premium.isPremium, isTrue);
      expect(await StorageService.isPremium(), isTrue);
    });

    test('restore of an active subscription unlocks', () async {
      final store = _Store()
        ..currentEntitlements = [
          _tx(expires: future, status: PurchaseStatus.restored),
        ];
      final premium = await _launch(store);
      expect(await premium.restore(), isTrue);
      expect(premium.isPremium, isTrue);
    });

    test('stored premium is premium on the first frame', () async {
      final premium = await _launch(_Store(), stored: true);
      expect(premium.isPremium, isTrue);
    });
  });

  group('(b) offline / StoreKit error with stored premium → stays premium', () {
    test('store unavailable on launch', () async {
      final premium = await _launch(_Store(available: false), stored: true);
      expect(premium.isPremium, isTrue);
      expect(await StorageService.isPremium(), isTrue);
    });

    test('products fail to load and the stream errors', () async {
      final store = _Store(failLoad: true);
      final premium = await _launch(store, stored: true);
      store.controller.addError(Exception('offline'));
      store.controller.add([_failed()]);
      await _settle();
      expect(premium.isPremium, isTrue);
      expect(await StorageService.isPremium(), isTrue);
    });

    test(
      'restore with no network answers nothing and downgrades nothing',
      () async {
        final premium = await _launch(_Store(failRestore: true), stored: true);
        await premium.restore();
        expect(premium.isPremium, isTrue);
        expect(await StorageService.isPremium(), isTrue);
      },
    );

    test('a leftover expiry date never downgrades the stored flag', () async {
      SharedPreferences.setMockInitialValues({
        'is_premium': true,
        'premium_expiry': lapsed.toIso8601String(),
      });
      final premium = PremiumProvider(service: _Store(available: false));
      await _settle();
      expect(premium.isPremium, isTrue);
      expect(await StorageService.isPremium(), isTrue);
    });
  });

  group('(c) refunded / revoked → no premium', () {
    test('refunded replay on Transaction.updates does not unlock', () async {
      final store = _Store();
      final premium = await _launch(store);
      store.controller.add([_tx(expires: future, revoked: now)]);
      await _settle();
      expect(premium.isPremium, isFalse);
      expect(await StorageService.isPremium(), isFalse);
      expect(store.completed, hasLength(1), reason: 'always finished');
    });

    test('refunded transaction on restore does not unlock', () async {
      final store = _Store()
        ..currentEntitlements = [
          _tx(expires: future, status: PurchaseStatus.restored, revoked: now),
        ];
      final premium = await _launch(store);
      await premium.restore();
      expect(premium.isPremium, isFalse);
    });

    test(
      'grandfathered: a refund replay never takes a stored flag away',
      () async {
        final store = _Store();
        final premium = await _launch(store, stored: true);
        store.controller.add([_tx(expires: future, revoked: now)]);
        await _settle();
        expect(premium.isPremium, isTrue);
      },
    );
  });

  group('(d) expired beyond the grace period → no premium', () {
    test('lapsed replay on Transaction.updates does not unlock', () async {
      final store = _Store();
      final premium = await _launch(store);
      store.controller.add([_tx(expires: lapsed)]);
      await _settle();
      expect(premium.isPremium, isFalse);
      expect(await StorageService.isPremium(), isFalse);
    });

    test(
      'StoreKit 1 restore of a lapsed subscription does not unlock',
      () async {
        // StoreKit 1 restore replays every past transaction, expired included.
        final store = _Store(storeKit2: false)
          ..currentEntitlements = [
            _tx(expires: lapsed, status: PurchaseStatus.restored),
          ];
        final premium = await _launch(store);
        await premium.restore();
        expect(premium.isPremium, isFalse);
      },
    );

    test('lapsed legacy weekly replay does not unlock', () async {
      final store = _Store();
      final premium = await _launch(store);
      store.controller.add([
        _tx(expires: lapsed, productId: 'com.bemestar.poc.pro.weekly'),
      ]);
      await _settle();
      expect(premium.isPremium, isFalse);
    });
  });

  group('(e) grace period / billing retry → stays premium', () {
    test('stored premium survives the failed renewal', () async {
      final store = _Store();
      final premium = await _launch(store, stored: true);
      store.controller.add([_tx(expires: inGrace)]);
      await _settle();
      expect(premium.isPremium, isTrue);
      expect(await StorageService.isPremium(), isTrue);
    });

    test(
      'restore during the grace period unlocks (currentEntitlements keeps it)',
      () async {
        // Fresh install / new iPhone while the card is being retried: StoreKit 2
        // still lists the subscription in currentEntitlements (inGracePeriod),
        // with an expiresDate already in the past.
        final store = _Store()
          ..currentEntitlements = [
            _tx(expires: inGrace, status: PurchaseStatus.restored),
          ];
        final premium = await _launch(store);
        expect(await premium.restore(), isTrue);
        expect(premium.isPremium, isTrue);
        expect(await StorageService.isPremium(), isTrue);
      },
    );
  });
}
