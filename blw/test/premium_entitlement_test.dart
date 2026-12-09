import 'dart:async';
import 'dart:convert';

import 'package:blw/l10n/app_localizations.dart';
import 'package:blw/providers/premium_provider.dart';
import 'package:blw/services/purchase_service.dart';
import 'package:blw/services/storage_service.dart';
import 'package:blw/widgets/paywall_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MARK: - Test doubles

class _FakePurchaseService extends PurchaseService {
  _FakePurchaseService() : super.forTesting();

  final StreamController<List<PurchaseDetails>> controller =
      StreamController<List<PurchaseDetails>>.broadcast();
  final List<PurchaseDetails> completed = [];

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => controller.stream;

  @override
  Future<bool> isAvailable() async => false;

  @override
  Future<void> buy(ProductDetails product) async {}

  @override
  Future<void> complete(PurchaseDetails purchase) async =>
      completed.add(purchase);
}

/// A StoreKit 2 transaction as the plugin delivers it: its
/// jsonRepresentation travels in localVerificationData.
PurchaseDetails _transaction({
  required DateTime expires,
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
    purchaseID: '1',
    verificationData: PurchaseVerificationData(
      localVerificationData: json,
      serverVerificationData: '',
      source: 'app_store',
    ),
    transactionDate: '0',
    status: PurchaseStatus.purchased,
  );
}

ProductDetails _yearlyProduct() => ProductDetails(
  id: PurchaseService.yearlyId,
  title: 'Yearly',
  description: '',
  price: r'$12.99',
  rawPrice: 12.99,
  currencyCode: 'USD',
);

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
}

// MARK: - Tests

void main() {
  final past = DateTime.now().subtract(const Duration(days: 40));
  final future = DateTime.now().add(const Duration(days: 300));

  testWidgets(
    'expired transaction on a fresh install: no unlock, paywall stays',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final service = _FakePurchaseService();
      final premium = PremiumProvider(service: service);
      var closed = 0;
      await tester.pumpWidget(
        ChangeNotifierProvider<PremiumProvider>.value(
          value: premium,
          child: MaterialApp(
            locale: const Locale('pt'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: const [Locale('pt'), Locale('en'), Locale('es')],
            home: Scaffold(
              body: PaywallView(
                isOnboarding: true,
                source: 'test',
                onClose: () => closed++,
              ),
            ),
          ),
        ),
      );
      await _settle(tester);

      service.controller.add([_transaction(expires: past)]);
      await _settle(tester);

      expect(premium.isPremium, isFalse);
      expect(await StorageService.isPremium(), isFalse);
      expect(closed, 0);
      expect(find.byType(PaywallView), findsOneWidget);
      expect(service.completed, hasLength(1), reason: 'always finished');
    },
  );

  testWidgets('refunded transaction does not unlock', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final service = _FakePurchaseService();
    final premium = PremiumProvider(service: service);
    await _settle(tester);

    service.controller.add([
      _transaction(expires: future, revoked: DateTime.now()),
    ]);
    await _settle(tester);

    expect(premium.isPremium, isFalse);
    expect(service.completed, hasLength(1));
  });

  testWidgets('valid purchase the user made unlocks and counts as a sale', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final service = _FakePurchaseService();
    final premium = PremiumProvider(service: service);
    await _settle(tester);

    await premium.buy(_yearlyProduct());
    service.controller.add([_transaction(expires: future)]);
    await _settle(tester);

    expect(premium.isPremium, isTrue);
    expect(premium.unlockedByUserPurchase, isTrue);
    expect(premium.purchasePending, isFalse);
    expect(await StorageService.isPremium(), isTrue);
  });

  testWidgets('active subscription replayed on its own unlocks, not a sale', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final service = _FakePurchaseService();
    final premium = PremiumProvider(service: service);
    await _settle(tester);

    service.controller.add([_transaction(expires: future)]);
    await _settle(tester);

    expect(premium.isPremium, isTrue);
    expect(premium.unlockedByUserPurchase, isFalse);
  });

  testWidgets('stored premium stays premium (grandfathered)', (tester) async {
    SharedPreferences.setMockInitialValues({'is_premium': true});
    final service = _FakePurchaseService();
    final premium = PremiumProvider(service: service);
    await _settle(tester);
    expect(premium.isPremium, isTrue);

    // Even an expired replay never takes it away.
    service.controller.add([_transaction(expires: past)]);
    await _settle(tester);

    expect(premium.isPremium, isTrue);
    expect(await StorageService.isPremium(), isTrue);
  });
}
