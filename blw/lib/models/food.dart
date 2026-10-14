enum FoodCategory {
  fruits,
  vegetables,
  proteins,
  grains,
  dairy,
  other,
}

enum AgeGroup {
  sixMonths,
  sevenMonths,
  eightMonths,
  nineMonths,
  tenToTwelveMonths,
  afterOneYear,
  twoYears,
  fourYears,
}

enum ChokingRisk {
  low,
  moderate,
  high,
}

extension FoodCategoryExtension on FoodCategory {
  String get displayName {
    switch (this) {
      case FoodCategory.fruits:
        return 'Frutas';
      case FoodCategory.vegetables:
        return 'Legumes e Verduras';
      case FoodCategory.proteins:
        return 'Proteinas';
      case FoodCategory.grains:
        return 'Cereais e Graos';
      case FoodCategory.dairy:
        return 'Laticinios';
      case FoodCategory.other:
        return 'Outros';
    }
  }

  String get icon {
    switch (this) {
      case FoodCategory.fruits:
        return '🍎';
      case FoodCategory.vegetables:
        return '🥕';
      case FoodCategory.proteins:
        return '🍗';
      case FoodCategory.grains:
        return '🌾';
      case FoodCategory.dairy:
        return '🧀';
      case FoodCategory.other:
        return '🍯';
    }
  }
}

extension AgeGroupExtension on AgeGroup {
  String get displayName {
    switch (this) {
      case AgeGroup.sixMonths:
        return '6 meses';
      case AgeGroup.sevenMonths:
        return '7 meses';
      case AgeGroup.eightMonths:
        return '8 meses';
      case AgeGroup.nineMonths:
        return '9 meses';
      case AgeGroup.tenToTwelveMonths:
        return '10-12 meses';
      case AgeGroup.afterOneYear:
        return 'Após 1 ano';
      case AgeGroup.twoYears:
        return '2 anos';
      case AgeGroup.fourYears:
        return '4 anos';
    }
  }
}

class Food {
  final String id;
  final String name;
  final String icon;
  final FoodCategory category;
  final AgeGroup minimumAge;
  final String preparationTip;
  final bool isAllergen;
  final String? allergenInfo;
  final ChokingRisk chokingRisk;

  /// Foods to delay or limit (honey, processed meats, popcorn...): listed for
  /// guidance, never offered as a "try next" suggestion.
  final bool isRestricted;

  const Food({
    required this.id,
    required this.name,
    required this.icon,
    required this.category,
    required this.minimumAge,
    required this.preparationTip,
    this.isAllergen = false,
    this.allergenInfo,
    this.chokingRisk = ChokingRisk.low,
    this.isRestricted = false,
  });
}
