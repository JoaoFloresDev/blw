import 'dart:developer' as developer;
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Central analytics facade. Every user-behavior event funnels through here
/// so event names stay consistent and call sites stay one-liners. Failures
/// are swallowed — analytics must never break a user flow.
/// Debug builds only print to console — QA sessions in the simulator must
/// never pollute the production funnel.
class AnalyticsService {
  // MARK: - Core

  static final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  static Future<void> _log(String name, [Map<String, Object>? params]) async {
    if (kDebugMode) {
      developer.log('analytics (debug, not sent): $name ${params ?? ''}');
      return;
    }
    try {
      await _analytics.logEvent(name: name, parameters: params);
    } catch (e) {
      developer.log('analytics drop: $name', error: e);
    }
  }

  /// Events named by a module (feature poll: feature_poll_*, feature_suggestion_*).
  static Future<void> log(String name, Map<String, Object> params) => _log(name, params);

  static Future<void> screen(String name) async {
    if (kDebugMode) return;
    try {
      await _analytics.logScreenView(screenName: name);
    } catch (e) {
      developer.log('analytics drop: screen $name', error: e);
    }
  }

  // MARK: - Onboarding

  /// Fired once per feature page (0-based) so drop-off inside the
  /// onboarding is measurable; the paywall step logs paywall_shown instead.
  /// [stepId] names the page (foods / log) so the funnel survives page
  /// reorders — since 12/2026 the onboarding has 2 pages, not 4.
  static Future<void> onboardingStepViewed(int step, String stepId) =>
      // String values: GA4 custom dimensions only capture string params.
      _log('onboarding_step_viewed', {'step': '$step', 'step_id': stepId});

  static Future<void> onboardingCompleted() => _log('onboarding_completed');

  // MARK: - Sales funnel

  /// [source] identifies which gate opened the paywall: diary_add, home_add,
  /// food_detail_add, log_edit, gallery_log, recipes, pdf_export, photo_limit,
  /// onboarding.
  static Future<void> paywallShown(String source) {
    paywallSource = source;
    return _log('paywall_shown', {'source': source});
  }

  /// Source of the paywall on screen (or last shown), so purchase outcomes
  /// that arrive on the StoreKit stream carry it too. 'launch' until a
  /// paywall is shown (the product load runs at app start).
  static String paywallSource = 'launch';

  static Future<void> paywallDismissed(String source) =>
      _log('paywall_dismissed', {'source': source});

  static Future<void> purchaseStarted(String plan, String source) =>
      _log('purchase_started', {'plan': plan, 'source': source});

  static Future<void> purchaseSuccess(String source) =>
      _log('purchase_success', {'source': source});

  static Future<void> purchaseRestored() => _log('purchase_restored');

  /// The native payment sheet ended without a purchase. Taxonomy §2.4:
  /// [reason] is 'cancelled' (the user dismissed the sheet — never a failure),
  /// 'failed' (a real StoreKit error, with [errorCode]) or 'pending'.
  static Future<void> purchaseAbandoned(
    String reason, {
    String? productId,
    String? errorCode,
  }) => _log('purchase_abandoned', {
    'reason': reason,
    'source': paywallSource,
    if (productId != null) 'product_id': productId,
    if (errorCode != null) 'error_code': errorCode,
  });

  /// The user dismissed the native payment sheet. Its own event so a cancel
  /// never reads as a failure (LEARNINGS #152).
  static Future<void> purchaseCancelled({String? productId}) async {
    await purchaseAbandoned('cancelled', productId: productId);
    await _log('purchase_cancelled', {
      'source': paywallSource,
      if (productId != null) 'product_id': productId,
    });
  }

  /// A real StoreKit error during a purchase (never a user cancel). Also
  /// closes the funnel as purchase_abandoned{reason: failed}, so
  /// started = success + abandoned.
  static Future<void> purchaseFailed(String errorCode, {String? productId}) async {
    final code = _code(errorCode);
    await purchaseAbandoned('failed', productId: productId, errorCode: code);
    await _log('purchase_failed', {
      'source': paywallSource,
      'error_code': code,
      if (productId != null) 'product_id': productId,
    });
  }

  /// The plans could not be loaded (store unavailable, query error, missing
  /// ids) or the paywall was shown / tapped without them.
  static Future<void> paywallProductsFailed(String errorCode, {String? source}) =>
      _log('paywall_products_failed', {
        'source': source ?? paywallSource,
        'error_code': _code(errorCode),
        'attempt': 1,
      });

  /// GA4 caps a param value at 100 characters.
  static String _code(String raw) {
    final code = raw.isEmpty ? 'unknown' : raw;
    return code.length > 100 ? code.substring(0, 100) : code;
  }

  /// Where the user went right after abandoning the payment sheet:
  /// 'retried' (tapped the CTA again), 'closed_paywall', 'left_app'
  /// (backgrounded within the watch window) or 'stayed_on_paywall'
  /// (still on the paywall when the window expired).
  static Future<void> postAbandonOutcome(String outcome, String source) =>
      _log('post_abandon_outcome', {'outcome': outcome, 'source': source});

  // MARK: - Core usage

  static Future<void> foodViewed(String foodId) =>
      _log('food_viewed', {'food_id': foodId});

  static Future<void> foodLogSaved({required bool firstTime, required int photoCount}) async {
    await _log('food_log_saved', {'first_time': '$firstTime', 'photo_count': photoCount});
    await coreAction('food_logged', {'photo_count': photoCount});
  }

  // MARK: - Activation

  static const _coreActionKey = 'analytics.didCoreAction';

  /// The moment the app delivered its value. `first` marks the very first time on
  /// this install, which is what predicts retention.
  static Future<void> coreAction(String kind, [Map<String, Object>? extra]) async {
    var first = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      first = !(prefs.getBool(_coreActionKey) ?? false);
      if (first) await prefs.setBool(_coreActionKey, true);
    } catch (_) {}
    await _log('core_action', {'kind': kind, 'first': '$first', ...?extra});
  }

  static final Set<String> _featuresUsedThisSession = <String>{};

  /// Feature adoption, comparable across every app in the lab. Only the FIRST
  /// use of each feature per session is logged (taxonomy 2.3) — the app's own
  /// events (food_log_saved, pdf_exported, recipes_opened...) keep counting
  /// every occurrence, so nothing is lost by de-duplicating here. The session
  /// is the app process: a cold start reports the feature again.
  static Future<void> featureUsed(String name, {required String source}) async {
    if (!_featuresUsedThisSession.add(name)) return;
    await _log('feature_used', {'name': name, 'source': source});
  }

  static Future<void> recipesOpened() => _log('recipes_opened');

  static Future<void> allergensOpened() => _log('allergens_opened');

  static Future<void> pdfExported() => _log('pdf_exported');

  static Future<void> galleryPhotoAdded() => _log('gallery_photo_added');

  /// The native review prompt was requested (ReviewPrompt.onEvent). Whether
  /// iOS actually drew it is not observable.
  static Future<void> reviewPromptRequested(String trigger) =>
      _log('review_prompt_requested', {'trigger': trigger});

  // MARK: - Navigation & secondary actions

  /// [tab] is diary, foods or gallery.
  static Future<void> tabViewed(String tab) => _log('tab_viewed', {'tab': tab});

  static Future<void> logOpened() => _log('food_log_opened');

  static Future<void> logDeleted() => _log('food_log_deleted');

  static Future<void> recipeViewed(String recipeId) =>
      _log('recipe_viewed', {'recipe_id': recipeId});

  static Future<void> tipsOpened() => _log('tips_opened');

  static Future<void> galleryPhotoViewed() => _log('gallery_photo_viewed');
}
