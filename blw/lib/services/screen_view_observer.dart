import 'package:flutter/widgets.dart';

import 'analytics_service.dart';

/// Stable `screen_name` values for `screen_view`. GA4 breaks every funnel down
/// by this string, so a rename restarts the series — these names must not drift
/// between versions. One entry per product screen, snake_case.
class ScreenNames {
  ScreenNames._();

  /// Route that hosts the three tabs. Never reported as is: it resolves to the
  /// tab currently on screen.
  static const tabHost = 'tab_host';

  // MARK: - Product screens
  static const diary = 'diary';
  static const foods = 'foods';
  static const gallery = 'gallery';
  static const addFoodLog = 'add_food_log';
  static const foodDetail = 'food_detail';
  static const foodLogDetail = 'food_log_detail';
  static const recipes = 'recipes';
  static const recipeDetail = 'recipe_detail';
  static const allergens = 'allergens';
  static const tips = 'tips';
  static const photoViewer = 'photo_viewer';
  static const paywall = 'paywall';

  /// The paywall opened by someone who already has premium.
  static const premiumStatus = 'premium_status';
}

/// The single place that emits `screen_view`. Product screens are pushed with a
/// stable [RouteSettings.name] (see [ScreenNames]) and this observer turns each
/// push, pop or replace into exactly one event — a new screen only has to name
/// its route instead of carrying an analytics call of its own.
///
/// Only named page routes count: dialogs, action sheets and pickers are not
/// screens, so neither showing nor dismissing one emits an event.
class ScreenViewObserver extends NavigatorObserver {
  /// The tabs live in an IndexedStack, so all three are built at once and no
  /// navigator event marks a tab switch: `MainTabScreen` reports the visible
  /// tab here. The same value answers for the tab host route when a pushed
  /// screen is popped. Null until the tabs exist — during onboarding the host
  /// route has no product screen to report.
  static String? _visibleTab;

  /// Remembers which tab the host route shows, without logging. Used when the
  /// tabs are built underneath another route (the onboarding paywall pre-warms
  /// the home): the pop that reveals them is what emits the event.
  static void setVisibleTab(String screenName) => _visibleTab = screenName;

  /// A tab is on screen now: remember it and log it.
  static void tabBecameVisible(String screenName) {
    setVisibleTab(screenName);
    AnalyticsService.screen(screenName);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _track(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // A dialog closing does not reveal a new screen — only a page route does.
    if (route is! PageRoute) return;
    _track(previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _track(newRoute);

  void _track(Route<dynamic>? route) {
    if (route is! PageRoute) return;
    final name = route.settings.name;
    if (name == null || name.isEmpty) return;
    if (name == Navigator.defaultRouteName || name == ScreenNames.tabHost) {
      final tab = _visibleTab;
      if (tab != null) AnalyticsService.screen(tab);
      return;
    }
    AnalyticsService.screen(name);
  }
}
