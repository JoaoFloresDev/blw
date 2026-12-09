import 'dart:developer' as developer;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Crash sensor. Wires Firebase Crashlytics to the two Flutter error
/// channels once Firebase is up:
/// - framework errors (build/layout/paint) are reported as NON-fatal — they
///   surface as a red/grey widget, not a crash, and counting them as fatal
///   inflates the crash-free rate;
/// - uncaught async/platform errors are reported as fatal.
/// Debug builds keep collection off so simulator QA never pollutes the
/// production crash-free numbers (same policy as AnalyticsService).
class CrashReporting {
  // MARK: - Setup

  static Future<void> configure() async {
    if (Firebase.apps.isEmpty) return; // Firebase failed to init: no-op.
    try {
      final crashlytics = FirebaseCrashlytics.instance;
      await crashlytics.setCrashlyticsCollectionEnabled(!kDebugMode);

      FlutterError.onError = crashlytics.recordFlutterError;
      PlatformDispatcher.instance.onError = (error, stack) {
        crashlytics.recordError(error, stack, fatal: true);
        return true;
      };
    } catch (e) {
      // Crash reporting must never block app startup.
      developer.log('crashlytics setup failed', error: e);
    }
  }

  // MARK: - Non-fatal

  /// A StoreKit error (price load, purchase — never a user cancel) as a
  /// non-fatal, so purchase problems show in Crashlytics next to the
  /// purchase_failed / paywall_products_failed events. Never throws.
  static Future<void> nonFatal(
    Object error, {
    StackTrace? stack,
    required String reason,
  }) async {
    if (Firebase.apps.isEmpty) return;
    try {
      await FirebaseCrashlytics.instance.recordError(
        error,
        stack ?? StackTrace.current,
        reason: reason,
        fatal: false,
      );
    } catch (e) {
      developer.log('crashlytics non-fatal drop: $reason', error: e);
    }
  }
}
