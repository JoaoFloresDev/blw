// Interruption schedule: the ONE place that says what may appear without a tap, and when.
// João 09/12/2026: "ordem de interrupções para não ter abertura com mais de uma [...] o
// melhor é que não tenha regra conflitante, não somente guard de prioridade que elimina a
// outra coisa". So the rules below are built never to fall due on the same open; the
// one-per-session guard in InterruptionCoordinator is only a safety net, and what it defers
// is still due on the next open (nothing is dropped).
//
// | Open                         | Shows by itself                                        |
// |------------------------------|--------------------------------------------------------|
// | 1 (onboarding)               | onboarding → closable paywall. Nothing else.           |
// | 2-4                          | nothing at launch; review prompt allowed at the aha    |
// | 5 (first open >= 5 it fits)  | suggestion modal at launch; no review in this session  |
// | 6+                           | nothing at launch; review prompt allowed at the aha    |
// | any                          | paywall on open: NEVER (BLW sells only on a premium    |
// |                              | tap — lab rule 09/12/2026), for free and subscribers   |
//
// Review prompt: the native one, requested only at the aha (a new food celebrated), and only
// in a session where nothing else showed and nothing else is due; its own throttle
// (ReviewPrompt: 3 positive events, 90-day cooldown, 3/year) applies on top.
// An "open" is a cold launch or a return after >= 30 min in the background.

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_opens_service.dart';

enum Interruption {
  onboardingPaywall,

  /// A paywall on open, by itself. BLW never schedules one (kept so the table is complete).
  openPaywall,

  /// A paywall the user opened with a tap: not an interruption, but the review waits.
  userPaywall,
  suggestionModal,
  reviewPrompt,
}

/// What the schedule needs to know about one open.
class OpenContext {
  const OpenContext({
    required this.open,
    required this.onboardingDoneBeforeOpen,
    required this.isPremium,
    required this.suggestionModalShown,
  });

  /// 1-based open number.
  final int open;

  /// The onboarding was finished before this open began (false on the onboarding launch).
  final bool onboardingDoneBeforeOpen;
  final bool isPremium;

  /// The suggestion modal already appeared once (it is shown once in the app's life).
  final bool suggestionModalShown;
}

/// Pure rules: no storage, no clock. Tested by test/interruption_schedule_test.dart.
class InterruptionSchedule {
  InterruptionSchedule._();

  /// First open that may carry the suggestion modal.
  static const int suggestionModalOpen = 5;

  /// Background time after which a resume counts as a new open (Firebase's session timeout).
  static const Duration newOpenAfterBackground = Duration(minutes: 30);

  /// The one interruption this open shows at launch, or null.
  static Interruption? atLaunch(OpenContext c) {
    if (!c.onboardingDoneBeforeOpen) return Interruption.onboardingPaywall;
    if (!c.suggestionModalShown && c.open >= suggestionModalOpen) {
      return Interruption.suggestionModal;
    }
    // BLW has no paywall on open: the slot stays empty for free users and subscribers.
    return null;
  }

  /// Whether the aha moment of this session may request the native review prompt.
  /// [shownThisSession] = anything already shown this session (launch item, a paywall the
  /// user opened, an earlier review request).
  static bool allowsReview(OpenContext c, {required Set<Interruption> shownThisSession}) {
    if (shownThisSession.isNotEmpty) return false;
    // Something is due on this open (and maybe still waiting for its slot): it goes first.
    return atLaunch(c) == null;
  }
}

/// Runtime side: counts opens, remembers what this session showed, and answers the screens.
class InterruptionCoordinator with WidgetsBindingObserver {
  InterruptionCoordinator._();

  static final InterruptionCoordinator instance = InterruptionCoordinator._();

  static const String suggestionShownKey = 'open5_poll_shown';

  SharedPreferences? _prefs;
  int _open = 0;
  bool _onboardingDoneBeforeOpen = true;
  bool Function() _isPremium = () => false;
  final Set<Interruption> _shown = {};
  DateTime? _backgroundedAt;

  /// Fired when a resume counts as a new open (the Diário re-checks its launch slot).
  final ValueNotifier<int> openTick = ValueNotifier<int>(0);

  /// Called once per cold launch, after AppOpensService counted it.
  Future<void> startLaunch({
    required int open,
    required bool onboardingDone,
    required bool Function() isPremium,
  }) async {
    _prefs ??= await SharedPreferences.getInstance();
    _open = open;
    _onboardingDoneBeforeOpen = onboardingDone;
    _isPremium = isPremium;
    _shown.clear();
    WidgetsBinding.instance.removeObserver(this);
    WidgetsBinding.instance.addObserver(this);
  }

  OpenContext get context => OpenContext(
        open: _open,
        onboardingDoneBeforeOpen: _onboardingDoneBeforeOpen,
        isPremium: _isPremium(),
        suggestionModalShown: _prefs?.getBool(suggestionShownKey) ?? false,
      );

  /// The launch item still waiting for its slot in this session, or null.
  Interruption? pendingLaunchItem() {
    if (_shown.isNotEmpty) return null;
    return InterruptionSchedule.atLaunch(context);
  }

  bool get allowsReview =>
      InterruptionSchedule.allowsReview(context, shownThisSession: _shown);

  /// Something appeared (by itself or because the user opened a paywall).
  void markShown(Interruption item) {
    _shown.add(item);
    if (item == Interruption.suggestionModal) {
      _prefs?.setBool(suggestionShownKey, true);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _backgroundedAt = DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      final since = _backgroundedAt;
      _backgroundedAt = null;
      if (since != null &&
          DateTime.now().difference(since) >= InterruptionSchedule.newOpenAfterBackground) {
        _newOpenOnResume();
      }
    }
  }

  Future<void> _newOpenOnResume() async {
    _open = await AppOpensService.incrementAndGetOpens();
    _onboardingDoneBeforeOpen = true;
    _shown.clear();
    openTick.value++;
  }
}
