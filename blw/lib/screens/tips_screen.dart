import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../services/analytics_service.dart';
import '../services/screen_view_observer.dart';
import '../widgets/info_block.dart';
import 'allergens_screen.dart';
import '../feature_poll/blw_feature_poll.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  static const Color _red = Color(0xFFFF3B30);
  static const Color _green = Color(0xFF34C759);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Large title header
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (Navigator.of(context).canPop())
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Icon(
                            CupertinoIcons.chevron_back,
                            color: AppColors.primary,
                            size: 28,
                          ),
                        ),
                      ),
                    Text(
                      l10n.blwTips,
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.tipsSubtitle,
                      style: const TextStyle(
                        fontSize: 17,
                        color: AppColors.textSecondary,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 1),
                          child: Icon(
                            CupertinoIcons.info_circle,
                            size: 15,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            l10n.safetyDisclaimer,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.35,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Tips content
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Center(
                  child: Image.asset(
                    'assets/images/tips_hero.png',
                    width: 168,
                    height: 168,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 8),

                // Safety Section
                _buildSectionHeader(context, l10n.sectionSafety, CupertinoIcons.shield_fill, _red),
                const SizedBox(height: 12),
                _buildBlockCard(
                  context,
                  id: 'tips.gagVsChoke',
                  icon: CupertinoIcons.exclamationmark_triangle_fill,
                  iconColor: _red,
                  title: l10n.get('safetyGagChokeTitle'),
                  initiallyExpanded: true,
                  children: _buildGagChoke(context, l10n),
                ),
                const SizedBox(height: 12),
                _buildBlockCard(
                  context,
                  id: 'tips.safeSetup',
                  icon: CupertinoIcons.checkmark_shield_fill,
                  iconColor: const Color(0xFF5856D6),
                  title: l10n.get('safetySetupTitle'),
                  children: [
                    _buildBulletList(
                      l10n.getList('safetySetupItem'),
                      icon: CupertinoIcons.checkmark_circle_fill,
                      iconColor: AppColors.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildBlockCard(
                  context,
                  id: 'tips.shapesByAge',
                  icon: CupertinoIcons.scissors,
                  iconColor: AppColors.secondary,
                  title: l10n.get('safetyShapesTitle'),
                  children: _buildShapes(l10n),
                ),
                const SizedBox(height: 12),
                _buildBlockCard(
                  context,
                  id: 'tips.avoid',
                  icon: CupertinoIcons.xmark_octagon_fill,
                  iconColor: const Color(0xFFAF52DE),
                  title: l10n.get('safetyAvoidTitle'),
                  children: _buildAvoid(l10n),
                ),
                const SizedBox(height: 12),
                _buildAllergensLink(context, l10n),

                // Getting Started Section
                const SizedBox(height: 24),
                _buildSectionHeader(context, l10n.sectionGettingStarted, CupertinoIcons.star_fill, const Color(0xFFFFCC00)),
                const SizedBox(height: 12),
                _buildBlockCard(
                  context,
                  id: 'tips.readiness',
                  icon: CupertinoIcons.clock_fill,
                  iconColor: const Color(0xFF007AFF),
                  title: l10n.get('safetyReadinessTitle'),
                  children: [
                    _buildParagraph(l10n.get('safetyReadinessIntro')),
                    const SizedBox(height: 10),
                    _buildBulletList(
                      l10n.getList('safetyReadinessItem'),
                      icon: CupertinoIcons.checkmark_circle_fill,
                      iconColor: AppColors.primary,
                    ),
                    const SizedBox(height: 6),
                    _buildParagraph(l10n.get('safetyReadinessFooter')),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTipCard(
                  context,
                  icon: CupertinoIcons.hand_raised_fill,
                  iconColor: AppColors.primary,
                  title: l10n.whatIsBLW,
                  content: l10n.whatIsBLWContent,
                ),

                // Routine and amounts
                const SizedBox(height: 24),
                _buildSectionHeader(context, l10n.get('sectionRoutine'), CupertinoIcons.calendar, const Color(0xFF007AFF)),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.mealRoutine',
                  icon: CupertinoIcons.calendar_today,
                  iconColor: const Color(0xFF007AFF),
                  title: l10n.get('infoRoutineTitle'),
                  children: const [InfoBlockContent(prefix: 'infoRoutine')],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.howMuch',
                  icon: CupertinoIcons.chart_bar_alt_fill,
                  iconColor: AppColors.secondary,
                  title: l10n.get('infoHowMuchTitle'),
                  children: const [InfoBlockContent(prefix: 'infoHowMuch')],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.milkDrinks',
                  icon: CupertinoIcons.drop_fill,
                  iconColor: const Color(0xFF00C7BE),
                  title: l10n.get('infoMilkDrinksTitle'),
                  children: const [InfoBlockContent(prefix: 'infoMilkDrinks')],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.buildPlate',
                  icon: CupertinoIcons.chart_pie_fill,
                  iconColor: AppColors.primary,
                  title: l10n.get('infoPlateTitle'),
                  children: const [InfoBlockContent(prefix: 'infoPlate')],
                ),

                // Nutrition Section
                const SizedBox(height: 24),
                _buildSectionHeader(context, l10n.sectionNutrition, CupertinoIcons.leaf_arrow_circlepath, AppColors.primary),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.ironVitamins',
                  icon: CupertinoIcons.bolt_fill,
                  iconColor: const Color(0xFFFF9500),
                  title: l10n.get('infoIronSuppTitle'),
                  children: const [InfoBlockContent(prefix: 'infoIronSupp')],
                ),
                const SizedBox(height: 12),
                _buildTipCard(
                  context,
                  icon: CupertinoIcons.sparkles,
                  iconColor: const Color(0xFFAF52DE),
                  title: l10n.varietyTip,
                  content: l10n.varietyTipContent,
                ),

                // Day to day
                const SizedBox(height: 24),
                _buildSectionHeader(context, l10n.get('sectionDayToDay'), CupertinoIcons.house_fill, const Color(0xFF5856D6)),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.poop',
                  icon: CupertinoIcons.info_circle_fill,
                  iconColor: const Color(0xFFA2845E),
                  title: l10n.get('infoPoopTitle'),
                  children: const [InfoBlockContent(prefix: 'infoPoop')],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.storage',
                  icon: CupertinoIcons.snow,
                  iconColor: const Color(0xFF32ADE6),
                  title: l10n.get('infoStorageTitle'),
                  children: const [InfoBlockContent(prefix: 'infoStorage')],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.labels',
                  icon: CupertinoIcons.tag_fill,
                  iconColor: _red,
                  title: l10n.get('infoLabelsTitle'),
                  children: const [InfoBlockContent(prefix: 'infoLabels', accent: _red)],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  id: 'tips.daycareOutingsSick',
                  icon: CupertinoIcons.person_3_fill,
                  iconColor: const Color(0xFF5856D6),
                  title: l10n.get('infoRoutineChangesTitle'),
                  children: const [InfoBlockContent(prefix: 'infoRoutineChanges')],
                ),

                // Practical Tips
                const SizedBox(height: 24),
                _buildSectionHeader(context, l10n.sectionPracticalTips, CupertinoIcons.lightbulb_fill, const Color(0xFFFFCC00)),
                const SizedBox(height: 12),
                _buildTipCard(
                  context,
                  icon: CupertinoIcons.heart_fill,
                  iconColor: const Color(0xFFFF2D55),
                  title: l10n.importantTips,
                  content: l10n.importantTipsContent,
                ),
                const SizedBox(height: 12),
                _buildTipCard(
                  context,
                  icon: CupertinoIcons.arrow_counterclockwise,
                  iconColor: const Color(0xFF00C7BE),
                  title: l10n.patience,
                  content: l10n.patienceContent,
                ),
                const SizedBox(height: 12),
                _buildTipCard(
                  context,
                  icon: CupertinoIcons.person_2_fill,
                  iconColor: const Color(0xFF5856D6),
                  title: l10n.familyMeals,
                  content: l10n.familyMealsContent,
                ),

                // Consult pediatrician card
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFFFCC00).withValues(alpha: 0.15),
                        const Color(0xFFFF9500).withValues(alpha: 0.15),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFFF9500).withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF9500).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          CupertinoIcons.doc_text_fill,
                          color: Color(0xFFFF9500),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.consultPediatrician,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.orange[900],
                                fontWeight: FontWeight.w500,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.safetyEmergencyLine,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.orange[900],
                                fontWeight: FontWeight.w700,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Permanent suggestion box entry (the Diário's "⋯" is gone).
                const SizedBox(height: 24),
                const BlwSuggestRow(),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // MARK: - Safety blocks

  List<Widget> _buildGagChoke(BuildContext context, AppLocalizations l10n) {
    final isPortuguese = Localizations.localeOf(context).languageCode == 'pt';
    return [
      _buildTintedBlock(
        color: _green,
        title: l10n.get('safetyGagTitle'),
        child: _buildBulletList(l10n.getList('safetyGagItem')),
      ),
      const SizedBox(height: 10),
      _buildTintedBlock(
        color: _red,
        title: l10n.get('safetyChokeTitle'),
        child: _buildBulletList(l10n.getList('safetyChokeItem')),
      ),
      const SizedBox(height: 14),
      _buildSubheader(l10n.get('safetyChokeStepsTitle'), color: _red),
      const SizedBox(height: 8),
      _buildNumberedList(l10n.getList('safetyChokeStep')),
      if (isPortuguese) ...[
        const SizedBox(height: 4),
        _buildCallEmergencyButton(l10n),
      ],
      const SizedBox(height: 12),
      _buildParagraph(l10n.get('safetyGagChokeCourse'), emphasized: true),
      const SizedBox(height: 8),
      _buildParagraph(l10n.get('safetyGagChokeReassurance')),
    ];
  }

  List<Widget> _buildShapes(AppLocalizations l10n) {
    return [
      _buildTintedBlock(
        color: AppColors.secondary,
        child: _buildParagraph(l10n.get('safetyShapesSquishTest'), emphasized: true),
      ),
      for (final group in const ['Six', 'Nine', 'Any', 'Examples']) ...[
        const SizedBox(height: 14),
        _buildSubheader(l10n.get('safetyShapes${group}Title')),
        const SizedBox(height: 8),
        _buildBulletList(l10n.getList('safetyShapes${group}Item')),
      ],
    ];
  }

  List<Widget> _buildAvoid(AppLocalizations l10n) {
    return [
      for (final group in const ['Before1', 'Before2', 'Choking', 'Never']) ...[
        _buildSubheader(
          l10n.get('safetyAvoid${group}Title'),
          color: group == 'Never' ? _red : null,
        ),
        const SizedBox(height: 8),
        _buildBulletList(
          l10n.getList('safetyAvoid${group}Item'),
          icon: CupertinoIcons.xmark_circle_fill,
          iconColor: group == 'Never' ? _red : AppColors.textSecondary,
        ),
        if (group != 'Never') const SizedBox(height: 12),
      ],
    ];
  }

  Widget _buildAllergensLink(BuildContext context, AppLocalizations l10n) {
    return Semantics(
      identifier: 'tips.allergensLink',
      button: true,
      label: l10n.get('safetyAllergensTitle'),
      child: Material(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            AnalyticsService.allergensOpened();
            AnalyticsService.featureUsed('allergens', source: ScreenNames.tips);
            Navigator.push(
              context,
              CupertinoPageRoute(
                settings: const RouteSettings(name: ScreenNames.allergens),
                builder: (_) => const AllergensScreen(),
              ),
            );
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: ExcludeSemantics(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF9500).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        CupertinoIcons.exclamationmark_shield_fill,
                        color: Color(0xFFFF9500),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        l10n.get('safetyAllergensTitle'),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      CupertinoIcons.chevron_right,
                      color: AppColors.textSecondary,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCallEmergencyButton(AppLocalizations l10n) {
    return Semantics(
      identifier: 'tips.callEmergency',
      button: true,
      label: l10n.safetyCallEmergency,
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        minimumSize: const Size(44, 44),
        color: _red,
        borderRadius: BorderRadius.circular(12),
        onPressed: () => launchUrl(Uri(scheme: 'tel', path: '192')),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(CupertinoIcons.phone_fill, size: 18, color: Colors.white),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                l10n.safetyCallEmergency,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // MARK: - Building blocks

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.4,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBlockCard(
    BuildContext context, {
    required String id,
    required IconData icon,
    required Color iconColor,
    required String title,
    required List<Widget> children,
    bool initiallyExpanded = false,
  }) {
    return Semantics(
      identifier: id,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            initiallyExpanded: initiallyExpanded,
            tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                letterSpacing: -0.4,
              ),
            ),
            iconColor: AppColors.textSecondary,
            collapsedIconColor: AppColors.textSecondary,
            children: children,
          ),
        ),
      ),
    );
  }

  Widget _buildTintedBlock({required Color color, String? title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            _buildSubheader(title, color: color),
            const SizedBox(height: 8),
          ],
          child,
        ],
      ),
    );
  }

  Widget _buildSubheader(String text, {Color? color}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        letterSpacing: -0.2,
        height: 1.3,
      ),
    );
  }

  Widget _buildParagraph(String text, {bool emphasized = false}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        color: emphasized ? AppColors.textPrimary : AppColors.textSecondary,
        fontWeight: emphasized ? FontWeight.w500 : FontWeight.w400,
        height: 1.5,
        letterSpacing: -0.2,
      ),
    );
  }

  Widget _buildBulletList(
    List<String> items, {
    IconData? icon,
    Color iconColor = AppColors.textSecondary,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (icon != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Icon(icon, size: 15, color: iconColor),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Text(
                      '•',
                      style: TextStyle(fontSize: 15, color: AppColors.textSecondary),
                    ),
                  ),
                const SizedBox(width: 8),
                Expanded(child: _buildParagraph(item)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildNumberedList(List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  margin: const EdgeInsets.only(top: 1),
                  decoration: BoxDecoration(
                    color: _red.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _red,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    items[i],
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                      height: 1.45,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildTipCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              letterSpacing: -0.4,
            ),
          ),
          iconColor: AppColors.textSecondary,
          collapsedIconColor: AppColors.textSecondary,
          children: [
            Text(
              content,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
                height: 1.6,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
