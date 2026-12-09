// Suggestion box of BLW: the 5th-open poll (one tap on 1 of 3 premium candidates, or
// "Outros") followed by the free-text question, plus the permanent "Sugerir uma ideia" row.
// João 09/12/2026 on b32. Answers: GA4 `feature_poll_answered(poll_id, option, position)` /
// `feature_suggestion_sent(source)` + one line in https://gambitstudiotech.com/api/suggest.php
// (kind "poll" or "suggestion") → lab hub. Everything goes through SuggestionOutbox: the user
// never sees a send failure. The 5th-open rule: OpenModalRule below.
// Decisions: reports/2026-12-09_b33/UX-DECISIONS.md §E.

import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'suggestion_outbox.dart';

// MARK: - 5th-open rule

/// When the suggestion modal may appear (João 09/12/2026): from the 5th open, once in the
/// app's life, never on the onboarding launch, and never on an open where a paywall or the
/// review prompt already showed (then it waits for the next open).
class OpenModalRule {
  OpenModalRule._();

  static const int firstOpen = 5;
  static const String shownKey = 'open5_poll_shown';

  static bool isDue({
    required int open,
    required bool onboardingDoneBeforeLaunch,
    required bool alreadyShown,
    required bool paywallShownThisOpen,
    required bool reviewRequestedThisOpen,
  }) {
    if (alreadyShown || !onboardingDoneBeforeLaunch || open < firstOpen) return false;
    return !paywallShownThisOpen && !reviewRequestedThisOpen;
  }
}

// MARK: - Config

class FeaturePollOption {
  const FeaturePollOption(this.id, this.title);

  /// `^[a-z0-9_]{1,30}$` ("weekly_menu"); reaches GA4 and the server.
  final String id;
  final String title;

  static const String otherId = 'other';
}

class FeaturePollStyle {
  const FeaturePollStyle({
    required this.accent,
    required this.cardBackground,
    required this.textPrimary,
    required this.textSecondary,
    required this.outline,
  });

  final Color accent;
  final Color cardBackground;
  final Color textPrimary;
  final Color textSecondary;
  final Color outline;
}

class FeaturePollConfig {
  const FeaturePollConfig({
    this.pollId = 'premium_v2',
    required this.appSlug,
    required this.bundleId,
    required this.appVersion,
    required this.languageCode,
    required this.options,
    required this.style,
    this.isPro = _never,
  });

  static bool _never() => false;

  final String pollId;
  final String appSlug;

  /// Sent as `X-Gambit-App` (com.gambitstudio.* or a legacy bundle the endpoint allows).
  final String bundleId;
  final String appVersion;
  final String languageCode;
  final List<FeaturePollOption> options;
  final FeaturePollStyle style;
  final bool Function() isPro;
}

/// Server minimum for a text suggestion (suggest.php rejects shorter text with a 400).
const int kSuggestionMinLength = 5;
const int kSuggestionMaxLength = 1000;

/// One use-day per return to the foreground + a flush of the outbox.
class _ResumeObserver with WidgetsBindingObserver {
  _ResumeObserver(this.service);

  final FeaturePollService service;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(service.outbox.flush());
    }
  }
}

// MARK: - Service

class FeaturePollService {
  FeaturePollService._({SuggestionOutbox? outbox}) {
    this.outbox = outbox ?? SuggestionOutbox(endpoint: _endpoint);
  }

  static final FeaturePollService instance = FeaturePollService._();

  @visibleForTesting
  factory FeaturePollService.forTesting({SuggestionOutbox? outbox}) =>
      FeaturePollService._(outbox: outbox);

  static const String firstUseKey = 'gck.poll.firstUse';
  static const String orderPrefix = 'gck.poll.order.';

  late final SuggestionOutbox outbox;

  /// Analytics hook: `(name, params)` → FirebaseAnalytics.logEvent.
  void Function(String name, Map<String, Object> params)? onEvent;

  SharedPreferences? _prefs;
  bool _didStartSession = false;

  /// Cold-launch count and whether the onboarding was done before this launch (main.dart).
  int launchOpen = 0;
  bool onboardingDoneBeforeLaunch = false;

  /// The modal appeared in this process: ReviewPrompt leaves its ask for the next aha.
  bool isCardVisibleThisSession = false;
  bool reviewRequestedThisSession = false;

  void noteReviewRequested() => reviewRequestedThisSession = true;

  bool get openModalShown => _prefs?.getBool(OpenModalRule.shownKey) ?? false;

  void noteOpenModalShown() {
    isCardVisibleThisSession = true;
    _prefs?.setBool(OpenModalRule.shownKey, true);
  }

  // MARK: Session

  /// Once per launch: install day + the outbox flush (items left by an earlier open).
  Future<void> startSession({DateTime? now}) async {
    if (_didStartSession) return;
    _didStartSession = true;
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    if (!prefs.containsKey(firstUseKey)) {
      await prefs.setInt(firstUseKey, (now ?? DateTime.now()).millisecondsSinceEpoch);
    }
    outbox.onEvent = onEvent;
    WidgetsBinding.instance.addObserver(_ResumeObserver(this));
    unawaited(outbox.flush());
  }

  String _endpoint() {
    if (kDebugMode) {
      final override = _prefs?.getString(SuggestionOutbox.debugEndpointKey);
      if (override != null && override.isNotEmpty) return override;
    }
    return SuggestionOutbox.defaultEndpoint;
  }

  int? daysSinceInstall({DateTime? now}) {
    final first = _prefs?.getInt(firstUseKey);
    if (first == null) return null;
    final start = DateTime.fromMillisecondsSinceEpoch(first);
    final end = now ?? DateTime.now();
    final a = DateTime(start.year, start.month, start.day);
    final b = DateTime(end.year, end.month, end.day);
    return max(0, b.difference(a).inHours ~/ 24);
  }

  /// The 3 options in this user's order (shuffled once, then fixed); "other" never included.
  List<FeaturePollOption> orderedOptions(FeaturePollConfig config, {Random? random}) {
    final options = config.options.where((o) => o.id != FeaturePollOption.otherId).toList();
    final ids = options.map((o) => o.id).toList();
    final key = '$orderPrefix${config.pollId}';
    final stored = _prefs?.getStringList(key);
    if (stored != null && stored.length == ids.length && stored.toSet().containsAll(ids)) {
      return stored.map((id) => options.firstWhere((o) => o.id == id)).toList();
    }
    options.shuffle(random ?? Random());
    _prefs?.setStringList(key, options.map((o) => o.id).toList());
    return options;
  }

  // MARK: Answers

  /// A tapped option (or "other", position = its row). Queued; never fails in the UI.
  void answer(String optionId, int position, FeaturePollConfig config, {required String source}) {
    onEvent?.call('feature_poll_answered', {
      'poll_id': config.pollId,
      'option': optionId,
      'position': '$position',
      'source': source,
    });
    unawaited(outbox.enqueue(
      bundleId: config.bundleId,
      payload: _basePayload(config, source)
        ..addAll({
          'kind': 'poll',
          'poll_id': config.pollId,
          'option': optionId,
          'position': position,
          'text': '',
        }),
    ));
  }

  /// A free-text suggestion. Queued; the caller thanks the user right away.
  void submitText(String text, FeaturePollConfig config, {required String source}) {
    final trimmed = text.trim();
    if (trimmed.length < kSuggestionMinLength) return;
    onEvent?.call('feature_suggestion_sent', {'source': source});
    unawaited(outbox.enqueue(
      bundleId: config.bundleId,
      payload: _basePayload(config, source)
        ..addAll({'chip': '', 'email': '', 'text': trimmed}),
    ));
  }

  Map<String, Object> _basePayload(FeaturePollConfig config, String source) => {
        'suggestion_id': newSuggestionId(),
        'app': config.appSlug,
        'app_version': config.appVersion,
        'locale': config.languageCode,
        'source': source,
        'days_since_install': daysBucket(daysSinceInstall()),
        'core_action_count': '',
        'is_pro': config.isPro(),
        'ios': osVersion(),
        // Debug builds tag their rows as test traffic (suggestions.py hides env != appstore).
        if (kDebugMode) 'env': 'debug',
      };

  // MARK: Helpers

  /// 0-1 · 2-7 · 8-30 · 30+ (same buckets as the suggestion box).
  static String daysBucket(int? days) {
    if (days == null) return '';
    if (days <= 1) return '0-1';
    if (days <= 7) return '2-7';
    if (days <= 30) return '8-30';
    return '30+';
  }

  /// "17.2" out of "Version 17.2 (Build 21C62)"; empty off iOS.
  static String osVersion() {
    if (!Platform.isIOS) return '';
    return RegExp(r'\d+(\.\d+)+').firstMatch(Platform.operatingSystemVersion)?.group(0) ?? '';
  }

  /// UUID v4: the outbox's idempotency key and the server's suggestion_id.
  static String newSuggestionId() {
    final r = Random.secure();
    String hex(int n) => List.generate(n, (_) => r.nextInt(16).toRadixString(16)).join();
    return '${hex(8)}-${hex(4)}-4${hex(3)}-${hex(4)}-${hex(12)}';
  }

  @visibleForTesting
  Future<void> loadForTesting() async {
    _prefs = await SharedPreferences.getInstance();
  }
}
