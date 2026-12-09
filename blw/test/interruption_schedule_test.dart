// InterruptionSchedule (João 09/12/2026): no open shows more than one thing by itself, the
// rules never fall due on the same open, and what waits is shown later, never dropped.
// Simulation: opens 1-40, one open per day, a new food celebrated (the aha) on every open.

import 'package:flutter_test/flutter_test.dart';

import 'package:blw/services/interruption_schedule.dart';

/// What each open showed, 1-based.
typedef Timeline = Map<int, List<Interruption>>;

/// [firstAhaOpen]: the first open with a celebrated food; ReviewPrompt asks from the 3rd
/// positive event on, with a 90-day cooldown (its real defaults).
Timeline simulate({required bool premium, required int firstAhaOpen, int opens = 40}) {
  const minPositiveEvents = 3;
  const cooldownDays = 90;
  final timeline = <int, List<Interruption>>{};
  var modalShown = false;
  var positives = 0;
  int? lastReviewDay;
  for (var open = 1; open <= opens; open++) {
    final shown = <Interruption>{};
    OpenContext ctx() => OpenContext(
          open: open,
          onboardingDoneBeforeOpen: open > 1,
          isPremium: premium,
          suggestionModalShown: modalShown,
        );
    final launch = InterruptionSchedule.atLaunch(ctx());
    if (launch != null) {
      shown.add(launch);
      if (launch == Interruption.suggestionModal) modalShown = true;
    }
    if (open >= firstAhaOpen) {
      positives++;
      final throttleOk = positives >= minPositiveEvents &&
          (lastReviewDay == null || open - lastReviewDay >= cooldownDays);
      if (throttleOk && InterruptionSchedule.allowsReview(ctx(), shownThisSession: shown)) {
        shown.add(Interruption.reviewPrompt);
        lastReviewDay = open;
      }
    }
    timeline[open] = shown.toList();
  }
  return timeline;
}

int firstOpenWith(Timeline t, Interruption i) => t.entries.firstWhere((e) => e.value.contains(i)).key;

void main() {
  for (final premium in [false, true]) {
    final who = premium ? 'subscriber' : 'free user';

    test('$who, aha from open 1 (3rd positive on open 3): at most one per open, all three show', () {
      final t = simulate(premium: premium, firstAhaOpen: 1);
      for (final e in t.entries) {
        expect(e.value.length, lessThanOrEqualTo(1), reason: 'open ${e.key}: ${e.value}');
      }
      expect(t[1], [Interruption.onboardingPaywall]);
      expect(firstOpenWith(t, Interruption.reviewPrompt), 3);
      expect(firstOpenWith(t, Interruption.suggestionModal), 5);
      expect(t.values.where((v) => v.contains(Interruption.suggestionModal)).length, 1,
          reason: 'the modal shows once in the app life');
      expect(t.values.any((v) => v.contains(Interruption.openPaywall)), isFalse,
          reason: 'BLW never shows a paywall on open');
    });

    test('$who: review and modal both due on open 5 → modal on 5, review on 6', () {
      // Positive events from open 3: the 3rd lands on open 5, the modal's open.
      final t = simulate(premium: premium, firstAhaOpen: 3);
      for (final e in t.entries) {
        expect(e.value.length, lessThanOrEqualTo(1), reason: 'open ${e.key}: ${e.value}');
      }
      expect(t[5], [Interruption.suggestionModal]);
      expect(t[6], [Interruption.reviewPrompt], reason: 'deferred, not dropped');
    });
  }

  test('the onboarding open never asks for a review, even with an aha', () {
    const ctx = OpenContext(open: 1, onboardingDoneBeforeOpen: false, isPremium: false, suggestionModalShown: false);
    expect(InterruptionSchedule.atLaunch(ctx), Interruption.onboardingPaywall);
    expect(InterruptionSchedule.allowsReview(ctx, shownThisSession: {}), isFalse);
  });

  test('a paywall the user opened keeps the review for a later session', () {
    const ctx = OpenContext(open: 8, onboardingDoneBeforeOpen: true, isPremium: false, suggestionModalShown: true);
    expect(InterruptionSchedule.allowsReview(ctx, shownThisSession: {Interruption.userPaywall}), isFalse);
    expect(InterruptionSchedule.allowsReview(ctx, shownThisSession: {}), isTrue);
  });

  test('a modal that could not fit on open 5 is still due on open 6 (never starved)', () {
    const open6 = OpenContext(open: 6, onboardingDoneBeforeOpen: true, isPremium: false, suggestionModalShown: false);
    expect(InterruptionSchedule.atLaunch(open6), Interruption.suggestionModal);
  });

  test('a user who updates past open 5 gets the modal once on the next open', () {
    const ctx = OpenContext(open: 37, onboardingDoneBeforeOpen: true, isPremium: true, suggestionModalShown: false);
    expect(InterruptionSchedule.atLaunch(ctx), Interruption.suggestionModal);
  });
}
