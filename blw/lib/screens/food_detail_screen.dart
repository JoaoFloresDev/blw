import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../models/food.dart';
import '../data/food_recipe_matcher.dart';
import '../data/recipes_data.dart';
import '../providers/premium_provider.dart';
import '../services/analytics_service.dart';
import '../services/screen_view_observer.dart';
import '../widgets/paywall_view.dart';
import 'add_food_log_screen.dart';
import 'tips_screen.dart';
import '../widgets/food_icon.dart';

class FoodDetailScreen extends StatelessWidget {
  final Food food;

  const FoodDetailScreen({super.key, required this.food});

  String _getCategoryName(BuildContext context, FoodCategory category) {
    final l10n = AppLocalizations.of(context);
    switch (category) {
      case FoodCategory.fruits:
        return l10n.fruits;
      case FoodCategory.vegetables:
        return l10n.vegetables;
      case FoodCategory.proteins:
        return l10n.proteins;
      case FoodCategory.grains:
        return l10n.grains;
      case FoodCategory.dairy:
        return l10n.dairy;
      case FoodCategory.other:
        return l10n.otherFoods;
    }
  }

  String _getAgeName(BuildContext context, AgeGroup age) {
    final l10n = AppLocalizations.of(context);
    switch (age) {
      case AgeGroup.sixMonths:
        return l10n.sixMonths;
      case AgeGroup.sevenMonths:
        return l10n.sevenMonths;
      case AgeGroup.eightMonths:
        return l10n.eightMonths;
      case AgeGroup.nineMonths:
        return l10n.nineMonths;
      case AgeGroup.tenToTwelveMonths:
        return l10n.tenToTwelveMonths;
      case AgeGroup.afterOneYear:
        return l10n.afterOneYear;
      case AgeGroup.twoYears:
        return l10n.twoYears;
      case AgeGroup.fourYears:
        return l10n.fourYears;
    }
  }

  Color _getCategoryColor(FoodCategory category) {
    switch (category) {
      case FoodCategory.fruits:
        return const Color(0xFFFF9500);
      case FoodCategory.vegetables:
        return const Color(0xFF34C759);
      case FoodCategory.proteins:
        return const Color(0xFFFF3B30);
      case FoodCategory.grains:
        return const Color(0xFFC79100);
      case FoodCategory.dairy:
        return const Color(0xFF007AFF);
      case FoodCategory.other:
        return const Color(0xFF8E8E93);
    }
  }

  List<Recipe> _getRelatedRecipes(String languageCode) {
    // Match against the PT recipes (stable keywords), then render the
    // localized versions of the matched recipes by id.
    final matchedIds = relatedRecipeIds(food).toSet();
    return recipesFor(languageCode)
        .where((r) => matchedIds.contains(r.id))
        .toList();
  }

  String _getRecipeCategoryName(AppLocalizations l10n, RecipeCategory category) {
    switch (category) {
      case RecipeCategory.breakfast:
        return l10n.breakfast;
      case RecipeCategory.lunch:
        return l10n.lunch;
      case RecipeCategory.dinner:
        return l10n.dinner;
      case RecipeCategory.snack:
        return l10n.snack;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final foodName = l10n.getFoodName(food.id);
    final foodPrep = l10n.getFoodPreparation(food.id);
    final foodAllergenInfo = l10n.getFoodAllergenInfo(food.id);
    final safetyNote = l10n.getFoodSafetyNote(food.id) ??
        (food.chokingRisk == ChokingRisk.high
            ? l10n.foodSafetyFallbackHigh
            : null);
    final relatedRecipes =
        _getRelatedRecipes(Localizations.localeOf(context).languageCode);
    final categoryColor = _getCategoryColor(food.category);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2F2F7),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.pop(context),
          child: const Icon(
            CupertinoIcons.chevron_back,
            color: AppColors.primary,
          ),
        ),
        title: Text(
          foodName,
          softWrap: true,
          maxLines: 2,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1C1C1E),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Food icon and name header
                  Center(
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            categoryColor.withValues(alpha: 0.2),
                            categoryColor.withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(36),
                        boxShadow: [
                          BoxShadow(
                            color: categoryColor.withValues(alpha: 0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Center(
                        child: FoodIcon(food, size: 70),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      foodName,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1C1C1E),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: categoryColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            food.minimumAge == AgeGroup.afterOneYear
                                ? l10n.fromOneYear
                                : l10n.fromAge(_getAgeName(context, food.minimumAge)),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: categoryColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (food.chokingRisk != ChokingRisk.low)
                          _buildChokingBadge(l10n),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Category section
                  _buildInfoCard(
                    context,
                    icon: CupertinoIcons.tag_fill,
                    iconColor: categoryColor,
                    title: l10n.category,
                    content: _getCategoryName(context, food.category),
                  ),
                  const SizedBox(height: 16),

                  // How to offer it safely
                  if (safetyNote != null) ...[
                    _buildSafetyCard(l10n, safetyNote),
                    const SizedBox(height: 16),
                  ],

                  // How to prepare section
                  _buildInfoCard(
                    context,
                    icon: CupertinoIcons.sparkles,
                    iconColor: const Color(0xFFFF9500),
                    title: l10n.howToPrepare,
                    content: foodPrep,
                    footnote: food.minimumAge == AgeGroup.sixMonths
                        ? l10n.get('safetyShapesSquishTest')
                        : null,
                  ),

                  // Allergen warning
                  if (food.isAllergen) ...[
                    const SizedBox(height: 16),
                    _buildAllergenWarning(context, l10n, foodAllergenInfo),
                  ],

                  // Related recipes section
                  if (relatedRecipes.isNotEmpty) ...[
                    const SizedBox(height: 28),
                    _buildRecipesSection(context, l10n, relatedRecipes),
                  ],

                  const SizedBox(height: 24),
                  _buildDisclaimerFooter(context, l10n),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
          // Add to diary button
          _buildAddToDiaryButton(context, l10n),
        ],
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
    String? footnote,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17,
                    color: Color(0xFF1C1C1E),
                    letterSpacing: -0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Color(0xFF8E8E93),
            ),
          ),
          if (footnote != null) ...[
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    CupertinoIcons.hand_point_right_fill,
                    size: 14,
                    color: Color(0xFFFF9500),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    footnote,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: Color(0xFF3C3C43),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildChokingBadge(AppLocalizations l10n) {
    final isHigh = food.chokingRisk == ChokingRisk.high;
    final label = isHigh ? l10n.chokingRiskHigh : l10n.chokingRiskModerate;
    final background = isHigh ? const Color(0xFFFFEBEE) : const Color(0xFFFFF4E0);
    final foreground = isHigh ? const Color(0xFFC62828) : const Color(0xFFA15C00);
    return Semantics(
      identifier: 'foodDetail.chokingRisk',
      label: label,
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                CupertinoIcons.exclamationmark_triangle_fill,
                size: 14,
                color: foreground,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSafetyCard(AppLocalizations l10n, String note) {
    final color = switch (food.chokingRisk) {
      ChokingRisk.high => const Color(0xFFFF3B30),
      ChokingRisk.moderate => const Color(0xFFFF9500),
      ChokingRisk.low => AppColors.primary,
    };
    return Semantics(
      identifier: 'foodDetail.safetyNote',
      container: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.35)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(CupertinoIcons.shield_lefthalf_fill, size: 18, color: color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.foodSafetyTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 17,
                      color: Color(0xFF1C1C1E),
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              note,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Color(0xFF3C3C43),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    CupertinoIcons.eye_fill,
                    size: 14,
                    color: Color(0xFF8E8E93),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.foodSafetyAlwaysLine,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8E8E93),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisclaimerFooter(BuildContext context, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.safetyDisclaimer,
          style: const TextStyle(
            fontSize: 13,
            height: 1.4,
            color: Color(0xFF8E8E93),
          ),
        ),
        Semantics(
          identifier: 'foodDetail.safetyGuide',
          button: true,
          label: l10n.safetyGuideLink,
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(44, 44),
            onPressed: () {
              AnalyticsService.tipsOpened();
              AnalyticsService.featureUsed('tips', source: ScreenNames.foodDetail);
              Navigator.push(
                context,
                CupertinoPageRoute(
                  settings: const RouteSettings(name: ScreenNames.tips),
                  builder: (_) => const TipsScreen(),
                ),
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  CupertinoIcons.shield_lefthalf_fill,
                  size: 15,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.safetyGuideLink,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAllergenWarning(BuildContext context, AppLocalizations l10n, String allergenInfo) {
    final displayInfo = allergenInfo.startsWith('allergen_')
        ? l10n.allergenDefaultInfo
        : allergenInfo;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFF3B30).withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF3B30).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  CupertinoIcons.exclamationmark_triangle_fill,
                  size: 18,
                  color: Color(0xFFFF3B30),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.allergenWarning,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17,
                    color: Color(0xFFFF3B30),
                    letterSpacing: -0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            displayInfo,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Color(0xFFB71C1C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipesSection(BuildContext context, AppLocalizations l10n, List<Recipe> recipes) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFAF52DE).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                CupertinoIcons.book_fill,
                size: 18,
                color: Color(0xFFAF52DE),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              l10n.recipes,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 17,
                color: Color(0xFF1C1C1E),
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...recipes.map((recipe) => _buildRecipeCard(context, recipe)),
      ],
    );
  }

  Widget _buildRecipeCard(BuildContext context, Recipe recipe) {
    final l10n = AppLocalizations.of(context);
    final isPremium = context.watch<PremiumProvider>().isPremium;
    // Same freemium rule as the recipes list: the free set opens directly,
    // everything else gates on tap.
    final locked = !isPremium &&
        !freeRecipeIds(recipesFor(Localizations.localeOf(context).languageCode))
            .contains(recipe.id);
    final tile = Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          trailing: locked ? const ProBadge() : null,
          onExpansionChanged: (open) {
            if (open) AnalyticsService.recipeViewed(recipe.id);
          },
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                recipe.icon,
                style: const TextStyle(fontSize: 26),
              ),
            ),
          ),
          title: Text(
            recipe.name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1C1C1E),
              letterSpacing: -0.3,
            ),
          ),
          subtitle: Wrap(
            spacing: 10,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFF34C759).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  l10n.recipeMinAge(recipe.ageMonths),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF34C759),
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    CupertinoIcons.clock_fill,
                    size: 12,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${recipe.prepTimeMinutes} min',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
              Text(
                _getRecipeCategoryName(l10n, recipe.category),
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[500],
                ),
              ),
              if (recipe.isAllergen) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF3B30).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    '⚠️',
                    style: TextStyle(fontSize: 10),
                  ),
                ),
              ],
            ],
          ),
          children: [
            const Divider(height: 1, color: Color(0xFFE5E5EA)),
            const SizedBox(height: 16),

            // Ingredients
            _buildRecipeSubsection(
              title: l10n.ingredients,
              icon: CupertinoIcons.list_bullet,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: recipe.ingredients.map((ingredient) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(color: Color(0xFF8E8E93))),
                      Expanded(
                        child: Text(
                          ingredient,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF3C3C43),
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Instructions
            _buildRecipeSubsection(
              title: l10n.instructions,
              icon: CupertinoIcons.text_alignleft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: recipe.instructions.asMap().entries.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            '${entry.key + 1}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF3C3C43),
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Tip
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF9E6),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFFCC00).withValues(alpha: 0.3)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💡', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      recipe.tip,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF8B6914),
                        height: 1.4,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: locked
          ? GestureDetector(
              onTap: () => PremiumGate.guard(
                context,
                source: 'recipes',
                onUnlocked: () {},
              ),
              child: AbsorbPointer(child: tile),
            )
          : tile,
    );
  }

  Widget _buildRecipeSubsection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: const Color(0xFF8E8E93)),
            const SizedBox(width: 6),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8E8E93),
                letterSpacing: -0.1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }

  Widget _buildAddToDiaryButton(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 34),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F7),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: CupertinoButton(
          padding: EdgeInsets.zero,
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(14),
          onPressed: () => Navigator.push(
            context,
            CupertinoPageRoute(
              settings: const RouteSettings(name: ScreenNames.addFoodLog),
              builder: (_) => AddFoodLogScreen(
                preselectedFood: food,
                source: ScreenNames.foodDetail,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(CupertinoIcons.add, size: 20, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                l10n.addToDiary,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
