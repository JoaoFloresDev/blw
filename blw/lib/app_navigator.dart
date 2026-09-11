import 'package:flutter/widgets.dart';

/// Root navigator of the app, attached to MaterialApp. Lets code without a
/// BuildContext (future notification taps, deep links) reach the navigator.
class AppNavigator {
  AppNavigator._();

  static final GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();
}
