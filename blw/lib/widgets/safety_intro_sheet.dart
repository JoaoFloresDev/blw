import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../screens/tips_screen.dart';
import '../services/analytics_service.dart';
import '../services/screen_view_observer.dart';
import '../services/storage_service.dart';

/// One-time safety intro for users who finished onboarding before the safety
/// page existed. Same content as the onboarding page.
class SafetyIntroSheet extends StatelessWidget {
  const SafetyIntroSheet({super.key});

  static bool _checked = false;

  /// Shows the sheet once; later calls are no-ops.
  static Future<void> showOnce(BuildContext context) async {
    if (_checked) return;
    _checked = true;
    if (await StorageService.isSafetyIntroSeen()) return;
    if (!await StorageService.isOnboardingComplete()) return;
    await StorageService.setSafetyIntroSeen();
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const SafetyIntroSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final maxHeight = MediaQuery.of(context).size.height * 0.88;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.separator,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.shield_lefthalf_fill,
                    size: 36,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.onboardingTitle4,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                for (final item in l10n.getList('onboardingSafetyItem'))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            CupertinoIcons.checkmark_circle_fill,
                            size: 18,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 6),
                Text(
                  l10n.onboardingDesc4,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                Semantics(
                  identifier: 'safetyIntro.acknowledge',
                  button: true,
                  child: SizedBox(
                    width: double.infinity,
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      minimumSize: const Size(44, 52),
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(14),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        l10n.onboardingSafetyCta,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Semantics(
                  identifier: 'safetyIntro.openGuide',
                  button: true,
                  child: CupertinoButton(
                    minimumSize: const Size(44, 44),
                    onPressed: () {
                      final navigator = Navigator.of(context);
                      navigator.pop();
                      AnalyticsService.tipsOpened();
                      AnalyticsService.featureUsed('tips', source: ScreenNames.foods);
                      navigator.push(
                        CupertinoPageRoute(
                          settings: const RouteSettings(name: ScreenNames.tips),
                          builder: (_) => const TipsScreen(),
                        ),
                      );
                    },
                    child: Text(
                      l10n.safetyGuideLink,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
