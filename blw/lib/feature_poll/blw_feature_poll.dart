// BLW's suggestion box (João 09/12/2026 on b32): the 5th-open modal (S1 poll → S2 text →
// thanks) and the permanent "Sugerir uma ideia" row at the bottom of the Tips screen. When the
// modal may appear: OpenModalRule (feature_poll.dart).
// Decisions: reports/2026-12-09_b33/UX-DECISIONS.md §E.

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../main.dart';
import '../providers/premium_provider.dart';
import '../widgets/paywall_view.dart';
import 'feature_poll.dart';
import 'feature_poll_widgets.dart';

/// pubspec version (Flutter has no bundle version without a plugin).
const String kBlwAppVersion = '1.6.1';
const String kBlwAppSlug = 'blw';
const String kBlwBundleId = 'com.bemestar.POC';

FeaturePollConfig blwPollConfig(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  final premium = context.read<PremiumProvider>();
  return FeaturePollConfig(
    appSlug: kBlwAppSlug,
    bundleId: kBlwBundleId,
    appVersion: kBlwAppVersion,
    languageCode: Localizations.localeOf(context).languageCode,
    options: [
      FeaturePollOption('weekly_menu', l10n.get('feature_poll.option.weekly_menu')),
      FeaturePollOption('more_recipes', l10n.get('feature_poll.option.more_recipes')),
      FeaturePollOption('allergen_plan', l10n.get('feature_poll.option.allergen_plan')),
    ],
    style: const FeaturePollStyle(
      accent: AppColors.primary,
      cardBackground: AppColors.cardBackground,
      textPrimary: AppColors.textPrimary,
      textSecondary: AppColors.textSecondary,
      outline: AppColors.separator,
    ),
    isPro: () => premium.isPremium,
  );
}

SuggestionFlowStrings blwSuggestionStrings(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return SuggestionFlowStrings(
    step1: l10n.get('poll5.step1'),
    step2: l10n.get('poll5.step2'),
    pollTitle: l10n.get('poll5.title'),
    pollSubtitle: l10n.get('poll5.subtitle'),
    other: l10n.get('poll5.other'),
    textTitle: l10n.get('suggest_idea.title'),
    textSubtitle: l10n.get('suggest_idea.subtitle'),
    placeholder: l10n.get('suggest_idea.placeholder'),
    send: l10n.get('suggest_idea.send'),
    skip: l10n.get('poll5.skip'),
    close: l10n.get('feature_poll.close'),
    thanksTitle: l10n.get('feature_poll.thanks_title'),
    thanksBody: l10n.get('suggest_idea.success_body'),
  );
}

/// The permanent entry (Tips row): the text step only.
Future<void> showBlwSuggestion(BuildContext context, String source) => showSuggestionFlowSheet(
      context,
      config: blwPollConfig(context),
      strings: blwSuggestionStrings(context),
      source: source,
      withPoll: false,
      background: AppColors.background,
    );

/// The 5th-open modal (OpenModalRule). Called by the Diário after its first frame.
Future<void> maybeShowBlwOpenModal(BuildContext context) async {
  await Future<void>.delayed(const Duration(milliseconds: 1200));
  if (!context.mounted) return;
  final service = FeaturePollService.instance;
  final due = OpenModalRule.isDue(
    open: service.launchOpen,
    onboardingDoneBeforeLaunch: service.onboardingDoneBeforeLaunch,
    alreadyShown: service.openModalShown,
    paywallShownThisOpen: PaywallView.shownThisLaunch,
    reviewRequestedThisOpen: service.reviewRequestedThisSession,
  );
  if (!due) return;
  // Only over the Diário itself, never over a pushed screen or another sheet: otherwise it
  // waits for the next open.
  if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
  service.noteOpenModalShown();
  FeaturePollService.instance.onEvent?.call('feature_poll_shown', {'poll_id': 'premium_v2'});
  await showSuggestionFlowSheet(
    context,
    config: blwPollConfig(context),
    strings: blwSuggestionStrings(context),
    source: 'open5_modal',
    withPoll: true,
    background: AppColors.background,
  );
}

/// "Sugerir uma ideia" row: last item of the Tips screen, low-key.
class BlwSuggestRow extends StatelessWidget {
  const BlwSuggestRow({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      identifier: 'tips.suggestIdea',
      button: true,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => showBlwSuggestion(context, 'tips_row'),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2)),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(CupertinoIcons.lightbulb_fill, size: 19, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.get('suggest_idea.row'),
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                ),
              ),
              const Icon(CupertinoIcons.chevron_right, size: 16, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
