import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_2_wrappers.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

import 'analytics_service.dart';
import 'crash_reporting.dart';

/// Unit a free trial is shown in: weeks become days, years become months.
enum TrialUnit { day, month }

/// A free-trial introductory offer, as configured in App Store Connect.
class FreeTrialOffer {
  final int value;
  final TrialUnit unit;

  const FreeTrialOffer({required this.value, required this.unit});
}

/// Low-level wrapper around the native StoreKit / in_app_purchase plugin.
/// Handles product loading, buying, restoring and completing transactions.
/// Entitlement state is owned by [PremiumProvider], not here.
class PurchaseService {
  // MARK: - Singleton
  static final PurchaseService instance = PurchaseService._();
  PurchaseService._();

  /// For test doubles only: subclasses override the store calls.
  @visibleForTesting
  PurchaseService.forTesting();

  // MARK: - Product IDs (must match App Store Connect)
  static const String weeklyId = 'com.bemestar.poc.pro.weekly.notrial';
  static const String yearlyId = 'com.bemestar.poc.pro.yearly';

  /// No longer offered on the paywall; existing subscribers keep premium.
  static const Set<String> legacyIds = {'com.bemestar.poc.pro.weekly'};

  /// Products the paywall sells.
  static Set<String> get productIds => {weeklyId, yearlyId};

  /// Products that grant premium when purchased or restored.
  static Set<String> get entitlementIds => {...productIds, ...legacyIds};

  // MARK: - Properties
  // Lazy so a test double never touches the platform plugin.
  late final InAppPurchase _iap = InAppPurchase.instance;

  // MARK: - Public Methods
  Future<bool> isAvailable() => _iap.isAvailable();

  Stream<List<PurchaseDetails>> get purchaseStream => _iap.purchaseStream;

  Future<List<ProductDetails>> loadProducts() async {
    final response = await _iap.queryProductDetails(productIds);
    final products = response.productDetails;
    _reportLoadProblem(response);
    // Cheapest first so weekly renders before yearly.
    products.sort((a, b) => a.rawPrice.compareTo(b.rawPrice));
    return products;
  }

  Future<void> buy(ProductDetails product) async {
    final param = PurchaseParam(productDetails: product);
    // Subscriptions are non-consumable for entitlement purposes.
    await _iap.buyNonConsumable(purchaseParam: param);
  }

  Future<void> restore() => _iap.restorePurchases();

  /// StoreKit 2 restore replays `Transaction.currentEntitlements` (active or
  /// in the billing grace period, never expired or refunded); StoreKit 1
  /// restore replays every past transaction.
  bool get restoreListsCurrentEntitlements =>
      InAppPurchaseStoreKitPlatform.isStoreKit2Enabled;

  Future<void> complete(PurchaseDetails purchase) async {
    if (purchase.pendingCompletePurchase) {
      await _iap.completePurchase(purchase);
    }
  }

  /// The product's free-trial introductory offer, or null when it has none.
  FreeTrialOffer? freeTrialOf(ProductDetails product) {
    if (product is AppStoreProduct2Details) {
      final offers =
          product.sk2Product.subscription?.promotionalOffers ??
          const <SK2SubscriptionOffer>[];
      for (final offer in offers) {
        if (offer.type != SK2SubscriptionOfferType.introductory ||
            offer.paymentMode != SK2SubscriptionOfferPaymentMode.freeTrial) {
          continue;
        }
        return _normalize(
          offer.period.value * offer.periodCount,
          isWeek: offer.period.unit == SK2SubscriptionPeriodUnit.week,
          isMonth: offer.period.unit == SK2SubscriptionPeriodUnit.month,
          isYear: offer.period.unit == SK2SubscriptionPeriodUnit.year,
        );
      }
      return null;
    }
    if (product is AppStoreProductDetails) {
      final intro = product.skProduct.introductoryPrice;
      if (intro == null ||
          intro.paymentMode != SKProductDiscountPaymentMode.freeTrail) {
        return null;
      }
      final period = intro.subscriptionPeriod;
      return _normalize(
        period.numberOfUnits * intro.numberOfPeriods,
        isWeek: period.unit == SKSubscriptionPeriodUnit.week,
        isMonth: period.unit == SKSubscriptionPeriodUnit.month,
        isYear: period.unit == SKSubscriptionPeriodUnit.year,
      );
    }
    return null;
  }

  /// Whether this Apple ID can still take the product's introductory offer.
  /// StoreKit 1 has no eligibility API, so it answers true there.
  Future<bool> isTrialEligible(String productId) async {
    if (!InAppPurchaseStoreKitPlatform.isStoreKit2Enabled) return true;
    try {
      return await SK2Product.isIntroductoryOfferEligible(productId);
    } catch (_) {
      return true;
    }
  }

  // MARK: - Private Methods
  /// paywall_products_failed + non-fatal when the query errored, came back
  /// empty or without one of the plans the paywall sells.
  void _reportLoadProblem(ProductDetailsResponse response) {
    final error = response.error;
    final String? code;
    if (error != null) {
      code = '${error.source}_${error.code}';
    } else if (response.productDetails.isEmpty) {
      code = 'empty';
    } else if (response.notFoundIDs.isNotEmpty) {
      code = 'missing_${(response.notFoundIDs.toList()..sort()).join(',')}';
    } else {
      code = null;
    }
    if (code == null) return;
    AnalyticsService.paywallProductsFailed(code);
    CrashReporting.nonFatal(
      error ?? StateError('products_load: $code'),
      reason: 'products_load',
    );
  }

  FreeTrialOffer? _normalize(
    int count, {
    required bool isWeek,
    required bool isMonth,
    required bool isYear,
  }) {
    if (count <= 0) return null;
    if (isYear) return FreeTrialOffer(value: count * 12, unit: TrialUnit.month);
    if (isMonth) return FreeTrialOffer(value: count, unit: TrialUnit.month);
    if (isWeek) return FreeTrialOffer(value: count * 7, unit: TrialUnit.day);
    return FreeTrialOffer(value: count, unit: TrialUnit.day);
  }
}
