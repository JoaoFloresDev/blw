import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../services/analytics_service.dart';
import '../services/crash_reporting.dart';
import '../services/purchase_service.dart';
import '../services/storage_service.dart';
import '../services/transaction_validity.dart';

/// Owns the premium entitlement state for the whole app.
/// Backed by [PurchaseService] (native StoreKit). Persists the unlocked
/// flag locally so the gate resolves instantly on every launch; purchases
/// are only restored when the user asks for it.
class PremiumProvider extends ChangeNotifier {
  // MARK: - Constants
  /// Free users can attach this many photos per food record.
  static const int freePhotosPerLog = 1;

  /// StoreKit may emit nothing at all when there is nothing to restore.
  static const Duration restoreTimeout = Duration(seconds: 10);

  /// Restored transactions can land on the stream just after the restore
  /// call itself returns.
  static const Duration _restoreGrace = Duration(seconds: 2);

  // MARK: - Properties
  final PurchaseService _service;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  Completer<bool>? _restoreCompleter;

  // MARK: - State
  bool _isPremium = false;
  bool _isLoading = true;
  bool _purchasePending = false;
  bool _isRestoring = false;
  bool _unlockedByRestore = false;
  bool _unlockedByUserPurchase = false;

  /// Product of the purchase the user started with [buy], until StoreKit
  /// answers. Only that purchase may unlock without the validity check.
  String? _purchaseInFlight;
  int _abandonCount = 0;
  List<ProductDetails> _products = [];
  Map<String, FreeTrialOffer> _eligibleTrials = {};

  // MARK: - Computed Properties
  bool get isPremium => _isPremium;
  bool get isLoading => _isLoading;
  bool get purchasePending => _purchasePending;
  bool get isRestoring => _isRestoring;

  /// True when the latest unlock came from a restore, not a new purchase.
  bool get unlockedByRestore => _unlockedByRestore;

  /// True only when the latest unlock is a purchase the user started here —
  /// the only case the paywall may log as purchase_success.
  bool get unlockedByUserPurchase => _unlockedByUserPurchase;

  /// Bumped every time the native payment sheet ends without a purchase,
  /// so the paywall UI can watch where the user goes next.
  int get abandonCount => _abandonCount;
  List<ProductDetails> get products => _products;
  bool get hasProducts => _products.isNotEmpty;

  ProductDetails? get weeklyProduct => _productById(PurchaseService.weeklyId);
  ProductDetails? get yearlyProduct => _productById(PurchaseService.yearlyId);

  // MARK: - Lifecycle
  PremiumProvider({PurchaseService? service})
    : _service = service ?? PurchaseService.instance {
    _init();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  // MARK: - Public Methods
  /// Returns true when the user is allowed to attach one more photo.
  bool canAddPhoto(int currentPhotoCount) {
    return _isPremium || currentPhotoCount < freePhotosPerLog;
  }

  /// The free trial this user can still take on [product], or null when the
  /// product has none, the user already used it, or products didn't load.
  FreeTrialOffer? trialFor(ProductDetails? product) {
    if (product == null) return null;
    return _eligibleTrials[product.id];
  }

  Future<void> buy(ProductDetails product) async {
    _purchasePending = true;
    _purchaseInFlight = product.id;
    notifyListeners();
    try {
      await _service.buy(product);
    } catch (error, stack) {
      // The sheet never opened (duplicate transaction, store error): a real
      // failure, never a cancel.
      AnalyticsService.purchaseFailed(_errorCode(error), productId: product.id);
      CrashReporting.nonFatal(error, stack: stack, reason: 'purchase_start');
      _purchasePending = false;
      _purchaseInFlight = null;
      notifyListeners();
    }
  }

  /// Asks StoreKit for the user's purchases. Resolves true once a restored
  /// entitlement unlocks premium, false when nothing arrives in time.
  Future<bool> restore() async {
    final running = _restoreCompleter;
    if (running != null) return running.future;

    final completer = Completer<bool>();
    _restoreCompleter = completer;
    _isRestoring = true;
    notifyListeners();

    final timeout = Timer(restoreTimeout, () => _finishRestore(_isPremium));
    unawaited(
      _service
          .restore()
          .then((_) {
            Future.delayed(_restoreGrace, () => _finishRestore(_isPremium));
          })
          .catchError((Object _) {
            _finishRestore(_isPremium);
          }),
    );

    final restored = await completer.future;
    timeout.cancel();
    return restored;
  }

  // MARK: - Private Methods
  Future<void> _init() async {
    // Resolve cached entitlement immediately for a snappy gate.
    _isPremium = await StorageService.isPremium();

    // Unfinished transactions and renewals still arrive here on launch.
    _subscription = _service.purchaseStream.listen(
      _onPurchasesUpdated,
      onDone: () => _subscription?.cancel(),
      onError: (_) {},
    );

    final available = await _service.isAvailable();
    if (available) {
      try {
        _products = await _service.loadProducts();
        _eligibleTrials = await _loadEligibleTrials(_products);
      } catch (error, stack) {
        AnalyticsService.paywallProductsFailed(_errorCode(error));
        CrashReporting.nonFatal(error, stack: stack, reason: 'products_load');
      }
    } else {
      AnalyticsService.paywallProductsFailed('store_unavailable');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<Map<String, FreeTrialOffer>> _loadEligibleTrials(
    List<ProductDetails> products,
  ) async {
    final trials = <String, FreeTrialOffer>{};
    for (final product in products) {
      final trial = _service.freeTrialOf(product);
      if (trial == null) continue;
      if (await _service.isTrialEligible(product.id)) {
        trials[product.id] = trial;
      }
    }
    return trials;
  }

  Future<void> _onPurchasesUpdated(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          _purchasePending = true;
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          final userPurchase =
              purchase.status == PurchaseStatus.purchased &&
              purchase.productID == _purchaseInFlight;
          // A replayed, expired or refunded transaction (Transaction.updates
          // on a fresh install) must not unlock nor close the paywall. The
          // purchase the user just made is trusted as is, so a wrong device
          // clock can never lock out someone who paid, and a restore lists
          // only what Apple still entitles (grace period included). Never
          // downgrades: a stored premium is left alone either way.
          final grants =
              PurchaseService.entitlementIds.contains(purchase.productID) &&
              (userPurchase ||
                  TransactionValidity.grantsAccess(
                    purchase,
                    restoreListsCurrentEntitlements:
                        _service.restoreListsCurrentEntitlements,
                  ));
          if (grants) {
            _unlockedByRestore =
                purchase.status == PurchaseStatus.restored ||
                _restoreCompleter != null;
            _unlockedByUserPurchase = userPurchase && !_unlockedByRestore;
            await _unlock();
          }
          if (grants || userPurchase || _purchaseInFlight == null) {
            _purchasePending = false;
            _purchaseInFlight = null;
          }
          // Always finished, valid or not, so StoreKit stops replaying it.
          await _service.complete(purchase);
          break;
        case PurchaseStatus.error:
        case PurchaseStatus.canceled:
          _logPurchaseEnd(purchase);
          _abandonCount++;
          _purchasePending = false;
          _purchaseInFlight = null;
          await _service.complete(purchase);
          break;
      }
    }
    notifyListeners();
    if (_isPremium && _restoreCompleter != null) _finishRestore(true);
  }

  void _finishRestore(bool restored) {
    final completer = _restoreCompleter;
    if (completer == null || completer.isCompleted) return;
    _restoreCompleter = null;
    _isRestoring = false;
    completer.complete(restored);
    notifyListeners();
  }

  Future<void> _unlock() async {
    _isPremium = true;
    await StorageService.setPremiumStatus(true);
  }

  /// A cancel is purchase_cancelled; anything else is purchase_failed with
  /// its error_code plus a non-fatal (taxonomy §2.4, LEARNINGS #152).
  /// StoreKit 2 can report a dismissed sheet as an error whose code says
  /// cancel — that still counts as a cancel.
  void _logPurchaseEnd(PurchaseDetails purchase) {
    final error = purchase.error;
    final code = error == null ? 'unknown' : '${error.source}_${error.code}';
    final cancelled =
        purchase.status == PurchaseStatus.canceled ||
        code.toLowerCase().contains('cancel');
    if (cancelled) {
      AnalyticsService.purchaseCancelled(productId: purchase.productID);
      return;
    }
    AnalyticsService.purchaseFailed(code, productId: purchase.productID);
    CrashReporting.nonFatal(
      error ?? StateError('purchase_error: $code'),
      reason: 'purchase',
    );
  }

  static String _errorCode(Object error) {
    if (error is PlatformException) return 'platform_${error.code}';
    if (error is IAPError) return '${error.source}_${error.code}';
    return error.runtimeType.toString();
  }

  ProductDetails? _productById(String id) {
    for (final product in _products) {
      if (product.id == id) return product;
    }
    return null;
  }
}
