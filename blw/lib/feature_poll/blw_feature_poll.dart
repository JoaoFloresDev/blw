// BLW's one-tap feature poll (card #375, 08/12/2026): the 3 premium candidates + "Outra
// coisa…", on the Diário tab between "Experimente" and the food log (the log grows without
// end, so its bottom is never seen — UX-DECISIONS.md). BLW has no Settings screen: "Sugerir
// uma ideia" lives in the "Mais" button of the Diário header. Rule / card / sheet:
// feature_poll.dart + feature_poll_widgets.dart (port of GambitCoreKit).

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../main.dart';
import '../providers/premium_provider.dart';
import 'feature_poll.dart';
import 'feature_poll_widgets.dart';

/// pubspec version (Flutter has no bundle version without a plugin); the update check also
/// reads the binary's timestamp, so a stale value here only mislabels the server line.
const String kBlwAppVersion = '1.6.0';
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
      FeaturePollOption('allergies', l10n.get('feature_poll.option.allergies')),
      FeaturePollOption('more_recipes', l10n.get('feature_poll.option.more_recipes')),
    ],
    strings: FeaturePollStrings(
      title: l10n.get('feature_poll.title'),
      subtitle: l10n.get('feature_poll.subtitle'),
      other: l10n.get('feature_poll.other'),
      close: l10n.get('feature_poll.close'),
      thanksTitle: l10n.get('feature_poll.thanks_title'),
      thanksBody: l10n.get('feature_poll.thanks_body'),
    ),
    style: const FeaturePollStyle(
      accent: AppColors.primary,
      cardBackground: AppColors.cardBackground,
      textPrimary: AppColors.textPrimary,
      textSecondary: AppColors.textSecondary,
      outline: AppColors.separator,
      cornerRadius: 16,
      shadowOpacity: 0.06,
    ),
    isPro: () => premium.isPremium,
  );
}

FeatureSuggestionStrings blwSuggestionStrings(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return FeatureSuggestionStrings(
    title: l10n.get('suggest_idea.title'),
    subtitle: l10n.get('suggest_idea.subtitle'),
    placeholder: l10n.get('suggest_idea.placeholder'),
    send: l10n.get('suggest_idea.send'),
    cancel: l10n.get('suggest_idea.cancel'),
    successTitle: l10n.get('feature_poll.thanks_title'),
    successBody: l10n.get('suggest_idea.success_body'),
    close: l10n.get('feature_poll.close'),
    error: l10n.get('suggest_idea.error'),
  );
}

Future<bool> showBlwSuggestion(BuildContext context, String source) => showFeatureSuggestionSheet(
      context,
      config: blwPollConfig(context),
      strings: blwSuggestionStrings(context),
      source: source,
      background: AppColors.background,
    );

/// The card's slot in the Diário feed: empty unless the rule says show.
class BlwPollSlot extends StatelessWidget {
  const BlwPollSlot({super.key});

  @override
  Widget build(BuildContext context) {
    final service = FeaturePollService.instance;
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final show = service.shouldShow('premium_v1', isBlocked: false);
        return AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: show
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: FeaturePollCard(
                    config: blwPollConfig(context),
                    onOther: () async {
                      final sent = await showBlwSuggestion(context, 'poll_other');
                      if (sent) service.closeAfterOther();
                    },
                  ),
                )
              : const SizedBox(width: double.infinity),
        );
      },
    );
  }
}

/// "Mais" in the Diário header (same white-card look as the PDF button): "Sugerir uma ideia".
class BlwMoreButton extends StatelessWidget {
  const BlwMoreButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: l10n.get('feature_poll.more'),
      excludeSemantics: true,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        minimumSize: const Size(44, 44),
        onPressed: () => showCupertinoModalPopup<void>(
          context: context,
          builder: (sheetContext) => CupertinoActionSheet(
            actions: [
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  showBlwSuggestion(context, 'settings');
                },
                child: Text(l10n.get('suggest_idea.row')),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () => Navigator.of(sheetContext).pop(),
              child: Text(l10n.get('suggest_idea.cancel')),
            ),
          ),
        ),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 3)),
            ],
          ),
          child: const Icon(CupertinoIcons.ellipsis, size: 22, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
