import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_localizations.dart';
import '../services/analytics_service.dart';
import '../services/screen_view_observer.dart';
import '../main.dart';
import '../models/food.dart';
import '../data/foods_data.dart';
import '../providers/food_log_provider.dart';
import 'food_detail_screen.dart';
import 'recipes_screen.dart';
import 'allergens_screen.dart';
import 'tips_screen.dart';
import '../widgets/food_icon.dart';

class FoodsScreen extends StatefulWidget {
  const FoodsScreen({super.key});

  @override
  State<FoodsScreen> createState() => _FoodsScreenState();
}

class _FoodsScreenState extends State<FoodsScreen> {
  static const _agePrefKey = 'foods.selectedAgeIndex';

  AgeGroup _selectedAge = AgeGroup.sixMonths;
  FoodCategory? _selectedCategory;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _restoreSelectedAge();
  }

  Future<void> _restoreSelectedAge() async {
    final prefs = await SharedPreferences.getInstance();
    final index = prefs.getInt(_agePrefKey);
    if (index != null && index >= 0 && index < AgeGroup.values.length) {
      setState(() => _selectedAge = AgeGroup.values[index]);
    }
  }

  void _selectAge(AgeGroup age) {
    setState(() => _selectedAge = age);
    SharedPreferences.getInstance()
        .then((prefs) => prefs.setInt(_agePrefKey, age.index));
  }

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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.foods,
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Row(
                      children: [
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          // The list itself is free to browse; individual
                          // recipes beyond the free set gate inside.
                          onPressed: () {
                            AnalyticsService.recipesOpened();
                            AnalyticsService.featureUsed('recipes',
                                source: ScreenNames.foods);
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                settings: const RouteSettings(
                                    name: ScreenNames.recipes),
                                builder: (_) => const RecipesScreen(),
                              ),
                            );
                          },
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.06),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  'assets/images/btn_recipes.png',
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            AnalyticsService.allergensOpened();
                            AnalyticsService.featureUsed('allergens',
                                source: ScreenNames.foods);
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                settings: const RouteSettings(
                                    name: ScreenNames.allergens),
                                builder: (_) => const AllergensScreen(),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.06),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Image.asset(
                              'assets/images/btn_allergens.png',
                              width: 30,
                              height: 30,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            AnalyticsService.tipsOpened();
                            AnalyticsService.featureUsed('tips',
                                source: ScreenNames.foods);
                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                settings:
                                    const RouteSettings(name: ScreenNames.tips),
                                builder: (_) => const TipsScreen(),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.06),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Image.asset(
                              'assets/images/btn_tips.png',
                              width: 30,
                              height: 30,
                              fit: BoxFit.contain,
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


          // Search
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
              child: CupertinoSearchTextField(
                placeholder: l10n.searchFoods,
                onChanged: (value) =>
                    setState(() => _searchQuery = value.trim()),
                backgroundColor: Colors.white,
              ),
            ),
          ),

          // Age filter
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.babyAge,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                      letterSpacing: -0.1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: AgeGroup.values.map((age) {
                        final isSelected = age == _selectedAge;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () => _selectAge(age),
                            child: Container(
                              constraints: const BoxConstraints(minHeight: 44),
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.primary : AppColors.cardBackground,
                                borderRadius: BorderRadius.circular(20),
                                border: isSelected ? null : Border.all(color: AppColors.separator),
                              ),
                              child: Text(
                                _getAgeName(context, age),
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: isSelected ? Colors.white : AppColors.textPrimary,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Category filter
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.category,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                      letterSpacing: -0.1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildCategoryChip(null, l10n.get('all'), '🍽️'),
                        ...FoodCategory.values.map((cat) => _buildCategoryChip(
                          cat,
                          _getCategoryName(context, cat),
                          cat.icon,
                        )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Foods list
          _buildFoodsList(),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(FoodCategory? category, String label, String icon) {
    final isSelected = category == _selectedCategory;
    final count = allFoods
        .where((food) =>
            food.minimumAge.index <= _selectedAge.index &&
            (category == null || food.category == category))
        .length;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => setState(() => _selectedCategory = category),
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.cardBackground,
            borderRadius: BorderRadius.circular(20),
            border: isSelected ? null : Border.all(color: AppColors.separator),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(icon, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.25)
                      : AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFoodsList() {
    final l10n = AppLocalizations.of(context);

    final l10nSearch = _searchQuery.toLowerCase();
    var foods = _searchQuery.isEmpty
        ? allFoods
            .where((food) => food.minimumAge.index <= _selectedAge.index)
            .toList()
        : allFoods.where((food) {
            final localized =
                AppLocalizations.of(context).getFoodName(food.id).toLowerCase();
            return localized.contains(l10nSearch) ||
                food.name.toLowerCase().contains(l10nSearch);
          }).toList();

    if (_selectedCategory != null) {
      foods = foods.where((food) => food.category == _selectedCategory).toList();
    }

    if (foods.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/foods_empty.png',
                width: 150,
                height: 150,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.noFoodsAvailable,
                style: const TextStyle(
                  fontSize: 17,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                l10n.noFoodsForAge(_getAgeName(context, _selectedAge)),
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Group by category
    final Map<FoodCategory, List<Food>> groupedFoods = {};
    for (var food in foods) {
      groupedFoods.putIfAbsent(food.category, () => []).add(food);
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          ...groupedFoods.entries.expand((entry) => [
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 12),
              child: Text(
                '${entry.key.icon} ${_getCategoryName(context, entry.key)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.4,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: entry.value.asMap().entries.map((foodEntry) {
                  final index = foodEntry.key;
                  final food = foodEntry.value;
                  final isLast = index == entry.value.length - 1;
                  return _buildFoodItem(food, isLast);
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
          ]),
        ]),
      ),
    );
  }

  Widget _buildFoodItem(Food food, bool isLast) {
    final l10n = AppLocalizations.of(context);
    final foodName = l10n.getFoodName(food.id);
    final displayName = foodName.startsWith('food_') ? food.name : foodName;
    final provider = context.watch<FoodLogProvider>();
    final timesOffered = provider.getLogsForFood(food.id).length;

    return Column(
      children: [
        Semantics(
          identifier: 'foods.item.${food.id}',
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              AnalyticsService.foodViewed(food.id);
              Navigator.push(
                context,
                CupertinoPageRoute(
                  settings: const RouteSettings(name: ScreenNames.foodDetail),
                  builder: (_) => FoodDetailScreen(food: food),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: FoodIcon(food, size: 28),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                displayName,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textPrimary,
                                  letterSpacing: -0.4,
                                ),
                              ),
                            ),
                            if (food.chokingRisk == ChokingRisk.high) ...[
                              const SizedBox(width: 6),
                              Semantics(
                                identifier: 'foods.chokingRisk.${food.id}',
                                label: l10n.chokingRiskHigh,
                                child: const ExcludeSemantics(
                                  child: Icon(
                                    CupertinoIcons.exclamationmark_triangle_fill,
                                    size: 15,
                                    color: AppColors.destructive,
                                  ),
                                ),
                              ),
                            ],
                            if (food.isAllergen) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.destructive.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  l10n.allergen,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.destructive,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              food.minimumAge == AgeGroup.afterOneYear
                                  ? l10n.fromOneYear
                                  : l10n.fromAge(_getAgeName(context, food.minimumAge)),
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                                letterSpacing: -0.1,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: timesOffered > 0
                                    ? AppColors.primary.withValues(alpha: 0.1)
                                    : AppColors.textSecondary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                timesOffered > 0
                                    ? l10n.timesOffered(timesOffered)
                                    : l10n.neverOffered,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: timesOffered > 0
                                      ? AppColors.primary
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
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
        if (!isLast)
          const Padding(
            padding: EdgeInsets.only(left: 78),
            child: Divider(height: 1),
          ),
      ],
    );
  }
}
