// 5th-open suggestion modal (João 09/12/2026 on b32): from open 5, once, never on the
// onboarding launch, and it waits for the next open when a paywall or the review prompt
// already showed on this one.

import 'package:flutter_test/flutter_test.dart';

import 'package:blw/feature_poll/feature_poll.dart';

bool due({int open = 5, bool onb = true, bool shown = false, bool paywall = false, bool review = false}) =>
    OpenModalRule.isDue(
      open: open,
      onboardingDoneBeforeLaunch: onb,
      alreadyShown: shown,
      paywallShownThisOpen: paywall,
      reviewRequestedThisOpen: review,
    );

void main() {
  test('opens 1-4 never, open 5 yes', () {
    for (var open = 1; open <= 4; open++) {
      expect(due(open: open), isFalse, reason: 'open $open');
    }
    expect(due(open: 5), isTrue);
  });

  test('once in the app life', () => expect(due(open: 9, shown: true), isFalse));

  test('never on the onboarding launch', () => expect(due(open: 5, onb: false), isFalse));

  test('a paywall or the review on this open → waits for the next open', () {
    expect(due(open: 5, paywall: true), isFalse);
    expect(due(open: 5, review: true), isFalse);
    expect(due(open: 6), isTrue, reason: 'still due on the next open');
  });
}
