import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('pt', 'BR'),
    Locale('en', 'US'),
    Locale('es', 'ES'),
  ];

  static final Map<String, Map<String, String>> _localizedValues = {
    'pt': _ptTranslations,
    'en': _enTranslations,
    'es': _esTranslations,
  };

  String get(String key) {
    return _lookup(key) ?? key;
  }

  String? _lookup(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['pt']?[key];
  }

  /// The translation for [key], or null when no language defines it.
  String? find(String key) => _lookup(key);

  /// Numbered keys `<prefix>1`, `<prefix>2`... until the first missing one.
  List<String> getList(String prefix) {
    final items = <String>[];
    for (var i = 1;; i++) {
      final value = _lookup('$prefix$i');
      if (value == null) return items;
      items.add(value);
    }
  }

  // App general
  String get appTitle => get('appTitle');
  String get appSubtitle => get('appSubtitle');

  // Navigation
  String get foods => get('foods');
  String get foodDiary => get('foodDiary');
  String get diaryTab => get('diaryTab');
  String get allergens => get('allergens');
  String get blwTips => get('blwTips');

  // Foods screen
  String get foodsSubtitle => get('foodsSubtitle');
  String get diarySubtitle => get('diarySubtitle');
  String get allergensSubtitle => get('allergensSubtitle');
  String get tipsSubtitle => get('tipsSubtitle');
  String get infoCardText => get('infoCardText');

  // Food categories
  String get fruits => get('fruits');
  String get vegetables => get('vegetables');
  String get proteins => get('proteins');
  String get grains => get('grains');
  String get dairy => get('dairy');
  String get otherFoods => get('otherFoods');

  // Age groups
  String get sixMonths => get('sixMonths');
  String get sevenMonths => get('sevenMonths');
  String get eightMonths => get('eightMonths');
  String get nineMonths => get('nineMonths');
  String get tenToTwelveMonths => get('tenToTwelveMonths');
  String get afterOneYear => get('afterOneYear');
  String get twoYears => get('twoYears');
  String get fourYears => get('fourYears');
  String fromAge(String age) => get('fromAge').replaceAll('{age}', age);
  String get fromOneYear => get('fromOneYear');

  // Acceptance
  String get loved => get('loved');
  String get liked => get('liked');
  String get neutral => get('neutral');
  String get disliked => get('disliked');
  String get refused => get('refused');

  // Reactions
  String get noReaction => get('noReaction');
  String get mildReaction => get('mildReaction');
  String get moderateReaction => get('moderateReaction');
  String get severeReaction => get('severeReaction');

  // Food detail
  String get category => get('category');
  String get babyAge => get('babyAge');
  String get startTrialButton => get('startTrialButton');
  String get notIntroducedYet => get('notIntroducedYet');
  String get tryNext => get('tryNext');
  String get searchFoods => get('searchFoods');
  String get howToPrepare => get('howToPrepare');
  String get allergenWarning => get('allergenWarning');
  String get allergenDefaultInfo => get('allergenDefaultInfo');
  String get addToDiary => get('addToDiary');

  // Food log
  String get noRecordsYet => get('noRecordsYet');
  String get startRecording => get('startRecording');
  String get addRecord => get('addRecord');
  String get today => get('today');
  String get yesterday => get('yesterday');
  String get deleteRecord => get('deleteRecord');
  String deleteRecordConfirm(String food) =>
      get('deleteRecordConfirm').replaceAll('{food}', food);
  String get cancel => get('cancel');
  String get delete => get('delete');

  // Food log detail
  String get details => get('details');
  String get edit => get('edit');
  String get acceptance => get('acceptance');
  String get reaction => get('reaction');
  String get deleteRecordButton => get('deleteRecordButton');

  // Add food log
  String get newRecord => get('newRecord');
  String get food => get('food');
  String get selectFood => get('selectFood');
  String get date => get('date');
  String get howWasAcceptance => get('howWasAcceptance');
  String get anyReaction => get('anyReaction');
  String get notes => get('notes');
  String get notesOptional => get('notesOptional');
  String get notesHint => get('notesHint');
  String get saveRecord => get('saveRecord');
  String recordSaved(String food) =>
      get('recordSaved').replaceAll('{food}', food);

  // Allergens screen
  String get allergenicFoods => get('allergenicFoods');
  String get whatAreAllergens => get('whatAreAllergens');
  String get allergensExplanation => get('allergensExplanation');
  String get howToIntroduce => get('howToIntroduce');
  String get step1 => get('step1');
  String get step2 => get('step2');
  String get step3 => get('step3');
  String get step4 => get('step4');
  String get step5 => get('step5');

  // Tips screen
  String get whenToStart => get('whenToStart');
  String get whenToStartContent => get('whenToStartContent');
  String get whatIsBLW => get('whatIsBLW');
  String get whatIsBLWContent => get('whatIsBLWContent');
  String get howToCut => get('howToCut');
  String get howToCutContent => get('howToCutContent');
  String get chokingVsGag => get('chokingVsGag');
  String get chokingVsGagContent => get('chokingVsGagContent');
  String get forbiddenFoods => get('forbiddenFoods');
  String get forbiddenFoodsContent => get('forbiddenFoodsContent');
  String get importantTips => get('importantTips');
  String get importantTipsContent => get('importantTipsContent');
  String get safety => get('safety');
  String get safetyContent => get('safetyContent');
  String get consultPediatrician => get('consultPediatrician');
  String get patience => get('patience');
  String get patienceContent => get('patienceContent');
  String get familyMeals => get('familyMeals');
  String get familyMealsContent => get('familyMealsContent');
  String get varietyTip => get('varietyTip');
  String get varietyTipContent => get('varietyTipContent');

  // Recipes
  String get recipes => get('recipes');
  String get recipesSubtitle => get('recipesSubtitle');
  String get recipe => get('recipe');
  String get all => get('all');
  String get breakfast => get('breakfast');
  String get lunch => get('lunch');
  String get dinner => get('dinner');
  String get snack => get('snack');
  String get allergen => get('allergen');
  String get ingredients => get('ingredients');
  String get instructions => get('instructions');
  String get tip => get('tip');
  String recipeMinAge(int months) =>
      get('recipeMinAge').replaceAll('{months}', '$months');
  String get recipesSafetyNotice => get('recipesSafetyNotice');

  // No foods message
  String get noFoodsAvailable => get('noFoodsAvailable');
  String noFoodsForAge(String age) =>
      get('noFoodsForAge').replaceAll('{age}', age);

  // Gallery and photos
  String get gallery => get('gallery');
  String get noPhotosYet => get('noPhotosYet');
  String get addPhotosHint => get('addPhotosHint');
  String get unlimitedPhotos => get('unlimitedPhotos');
  String get upgradeToPremium => get('upgradeToPremium');
  String get shareGalleryText => get('shareGalleryText');
  String sharePhotoText(String foodName) =>
      get('sharePhotoText').replaceAll('{food}', foodName);
  String get deletePhoto => get('deletePhoto');
  String get deletePhotoConfirm => get('deletePhotoConfirm');
  String get addPhoto => get('addPhoto');
  String get takePhoto => get('takePhoto');
  String get chooseFromGallery => get('chooseFromGallery');
  String get photos => get('photos');
  String get photoLimitReached => get('photoLimitReached');

  // Premium
  String get youArePremium => get('youArePremium');
  String get premiumActiveDescription => get('premiumActiveDescription');
  String get validUntil => get('validUntil');
  String get goBack => get('goBack');
  String get goPremium => get('goPremium');
  String get premiumDescription => get('premiumDescription');
  String get monthlyPlan => get('monthlyPlan');
  String get monthlyPlanDescription => get('monthlyPlanDescription');
  String get yearlyPlan => get('yearlyPlan');
  String get yearlyPlanDescription => get('yearlyPlanDescription');
  String get lifetimePlan => get('lifetimePlan');
  String get lifetimePlanDescription => get('lifetimePlanDescription');
  String get restorePurchases => get('restorePurchases');
  String get purchaseDisclaimer => get('purchaseDisclaimer');
  String get featureUnlimitedPhotos => get('featureUnlimitedPhotos');
  String get featureMoreRecipes => get('featureMoreRecipes');
  String get featureNoAds => get('featureNoAds');
  String get featurePrioritySupport => get('featurePrioritySupport');
  String get mostPopular => get('mostPopular');
  String get purchaseSuccess => get('purchaseSuccess');
  String timesOffered(int count) => get('timesOffered').replaceAll('{count}', count.toString());
  String get neverOffered => get('neverOffered');

  // Celebration
  String get firstTime => get('firstTime');
  String get addedToDiary => get('addedToDiary');
  String get tapToContinue => get('tapToContinue');

  // Home screen
  String get quickActions => get('quickActions');
  String get addRecordSubtitle => get('addRecordSubtitle');
  String get progress => get('progress');
  String get foodsTried => get('foodsTried');
  String get totalRecords => get('totalRecords');
  String get photosSaved => get('photosSaved');
  String get recentActivity => get('recentActivity');
  String foodsTriedOf(int tried, int total) => get('foodsTriedOf').replaceAll('{tried}', tried.toString()).replaceAll('{total}', total.toString());

  // Onboarding
  String get onboardingTitle2 => get('onboardingTitle2');
  String get onboardingDesc2 => get('onboardingDesc2');
  String get onboardingTitle3 => get('onboardingTitle3');
  String get onboardingDesc3 => get('onboardingDesc3');
  String get getStarted => get('getStarted');
  String get next => get('next');
  String get bestValueBadge => get('bestValueBadge');

  // Tips screen sections
  String get sectionGettingStarted => get('sectionGettingStarted');
  String get sectionSafety => get('sectionSafety');
  String get sectionPracticalTips => get('sectionPracticalTips');
  String get sectionNutrition => get('sectionNutrition');

  // Safety guide
  String get safetyDisclaimer => get('safetyDisclaimer');
  String get safetyEmergencyLine => get('safetyEmergencyLine');
  String get safetyCallEmergency => get('safetyCallEmergency');
  String get safetyGuideLink => get('safetyGuideLink');
  String get foodSafetyTitle => get('foodSafetyTitle');
  String get foodSafetyFallbackHigh => get('foodSafetyFallbackHigh');
  String get foodSafetyAlwaysLine => get('foodSafetyAlwaysLine');
  String get chokingRiskHigh => get('chokingRiskHigh');
  String get chokingRiskModerate => get('chokingRiskModerate');

  // Paywall / Premium
  String get paywallTitle => get('paywallTitle');
  String get paywallSubtitle => get('paywallSubtitle');
  String get paywallFeatureDiary => get('paywallFeatureDiary');
  String get paywallFeature1 => get('paywallFeature1');
  String get paywallFeature2 => get('paywallFeature2');
  String get paywallFeature3 => get('paywallFeature3');
  String get paywallFeature4 => get('paywallFeature4');
  String get planWeekly => get('planWeekly');
  String get planYearly => get('planYearly');
  String get perWeek => get('perWeek');
  String get perYear => get('perYear');
  String get freeTrialBadge => get('freeTrialBadge');
  String get trialNote => get('trialNote');
  String get continueButton => get('continueButton');
  String get privacyPolicy => get('privacyPolicy');
  String get termsOfUse => get('termsOfUse');
  String get restoreSuccess => get('restoreSuccess');
  String get restoreNone => get('restoreNone');
  String get restoringPurchases => get('restoringPurchases');
  String get premiumActiveTag => get('premiumActiveTag');
  String get premiumActiveTagHint => get('premiumActiveTagHint');
  String get premiumActiveTitle => get('premiumActiveTitle');
  String get premiumOwnedSubtitle => get('premiumOwnedSubtitle');
  String get manageSubscription => get('manageSubscription');
  String get rateApp => get('rateApp');
  String freeTrialDuration(int count, {required bool months}) {
    final key = months
        ? (count == 1 ? 'freeTrialMonth' : 'freeTrialMonths')
        : (count == 1 ? 'freeTrialDay' : 'freeTrialDays');
    return get(key).replaceAll('{n}', '$count');
  }
  String get purchaseUnavailable => get('purchaseUnavailable');
  String get premiumFeatureTitle => get('premiumFeatureTitle');
  String get recipesPremiumSubtitle => get('recipesPremiumSubtitle');
  String weeklyEquivalent(String price) =>
      get('weeklyEquivalent').replaceAll('{price}', price);

  // Gallery add-photo prompt
  String get logMealPromptTitle => get('logMealPromptTitle');
  String get logMealPromptMessage => get('logMealPromptMessage');
  String get logMealPromptYes => get('logMealPromptYes');
  String get logMealPromptNo => get('logMealPromptNo');

  // Food names
  String getFoodName(String foodId) => get('food_$foodId');
  String getFoodPreparation(String foodId) => get('prep_$foodId');
  String getFoodAllergenInfo(String foodId) => get('allergen_$foodId');
  String? getFoodSafetyNote(String foodId) => _lookup('safety_$foodId');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['pt', 'en', 'es'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

// Portuguese translations
const Map<String, String> _ptTranslations = {
  // ===== Foods expansion to 120 (2026-08) =====
  'food_nectarina': 'Nectarina',
  'prep_nectarina': 'Bem madura e macia, sem caroço, em fatias grossas. Se estiver firme, cozinhe no vapor até amaciar. A partir de 9 meses, pedacinhos macios.',
  'food_figo': 'Figo',
  'prep_figo': 'Maduro e macio, lavado, cortado ao meio ou em 4 para o bebê comer a polpa. Figo seco só hidratado e picado bem fino.',
  'food_lichia': 'Lichia',
  'prep_lichia': 'Só fruta bem madura, sem casca e sem caroço, picada bem fino ou cortada em 4 e achatada. Ofereça junto de uma refeição, nunca em jejum. Inteira, só depois dos 2 anos.',
  'food_graviola': 'Graviola',
  'prep_graviola': 'Polpa bem madura sem nenhuma semente, amassada ou misturada em papas. Coe os fiapos duros. Nunca sementes: elas são tóxicas.',
  'food_nabo': 'Nabo',
  'prep_nabo': 'Cozido até ficar bem macio, em palitos grossos ou purê. Fica suave e levemente adocicado. Cru, não.',
  'food_rabanete': 'Rabanete',
  'prep_rabanete': 'Sempre cozido até ficar bem macio (cru é duro e picante): 6 a 9 meses em metades grandes ou amassado; depois, fatias finas cozidas. Cru, só ralado fino depois dos 12 meses.',
  'food_acelga': 'Acelga',
  'prep_acelga': 'Folhas cozidas ou refogadas e picadas bem fino, misturadas em purês ou arroz. Os talos precisam cozinhar mais até ficarem macios; ofereça-os em tiras.',
  'food_aspargo': 'Aspargo',
  'prep_aspargo': 'Talos grossos cozidos inteiros até ficarem bem macios, sem a base fibrosa, para o bebê segurar. A partir de 9 meses, pedacinhos macios. Cru ou durinho, não.',
  'food_funcho': 'Erva-doce (Funcho)',
  'prep_funcho': 'Bulbo assado ou cozido até ficar bem macio, em fatias grossas ou picado na comida. Cru, só em fatias bem finas depois dos 12 meses. Sabor suave de anis.',
  'food_ervilha_torta': 'Ervilha-torta',
  'prep_ervilha_torta': 'Tire o fio e cozinhe até ficar bem macia. 6 a 9 meses: vagem inteira levemente achatada, para segurar. A partir de 9 meses, pedacinhos com as ervilhas de dentro amassadas. Crua, não.',
  'food_ovo_codorna': 'Ovo de Codorna',
  'prep_ovo_codorna': 'Cozinhe bem e corte em quartos. Nunca inteiro — o formato redondo é risco de engasgo.',
  'allergen_ovo_codorna': 'Contém ovo, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_carne_moida': 'Carne Moída',
  'prep_carne_moida': 'Faça almôndegas macias e alongadas, bem cozidas, ou solta e úmida misturada a purês. Rica em ferro.',
  'food_castanha_para': 'Castanha-do-Pará',
  'prep_castanha_para': 'Só depois de 1 ano, por causa do selênio: uma castanha pode passar do limite diário do bebê. Ofereça ralada bem fina ou em pasta lisa diluída, no máximo meia castanha por dia, poucas vezes na semana.',
  'allergen_castanha_para': 'Contém oleaginosa (castanha), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Introduza cada castanha separadamente.',
  'food_pistache': 'Pistache',
  'prep_pistache': 'Como pasta fina diluída ou moído como farinha na comida. Inteiro só depois dos 4 anos.',
  'allergen_pistache': 'Contém oleaginosa (castanha), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Introduza cada castanha separadamente.',
  'food_macadamia': 'Macadâmia',
  'prep_macadamia': 'Como pasta fina diluída ou ralada sobre a comida. Muito dura — inteira só depois dos 4 anos.',
  'allergen_macadamia': 'Contém oleaginosa (castanha), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Introduza cada castanha separadamente.',
  'food_painco': 'Painço',
  'prep_painco': 'Cozinhe como mingau cremoso ou em bolinhos prensados. Sem glúten e fácil de digerir.',
  'food_trigo_sarraceno': 'Trigo Sarraceno',
  'prep_trigo_sarraceno': 'Apesar do nome, não tem glúten. Cozinhe bem em mingau ou use a farinha em panquecas.',
  'food_pao_sirio': 'Pão Sírio',
  'prep_pao_sirio': 'Em tiras, levemente aquecido ou torrado, puro ou com pasta úmida (homus, tahine). Prefira versões com pouco sal. Contém glúten.',
  'allergen_pao_sirio': 'Contém trigo (glúten), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Doença celíaca na família: converse com o pediatra.',
  'food_iogurte_grego': 'Iogurte Grego Natural',
  'prep_iogurte_grego': 'Natural e integral, sem açúcar. Mais espesso, ótimo para o bebê pegar com colher pré-carregada.',
  'allergen_iogurte_grego': 'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_queijo_fresco': 'Queijo Minas Frescal',
  'prep_queijo_fresco': 'Só minas frescal industrializado (pasteurizado, com selo SIF); o artesanal de leite cru pode transmitir listeria e brucelose. Ofereça em fatias finas, amassado ou derretido, e prefira versões com pouco sal.',
  'allergen_queijo_fresco': 'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  // ===== Foods expansion to 100 (2026-08) =====
  'food_uva': 'Uva',
  'prep_uva': 'Corte SEMPRE em 4 no sentido do comprimento e, para bebês até 9 meses, achate cada pedaço. Prefira uva sem sementes. Inteira ou só ao meio é risco grave de engasgo até os 4 anos.',
  'food_pessego': 'Pêssego',
  'prep_pessego': 'Bem maduro e macio, sem caroço, em fatias grossas com ou sem casca. Se estiver firme, cozinhe no vapor até amaciar. A partir de 9 meses, pedacinhos macios.',
  'food_ameixa': 'Ameixa',
  'prep_ameixa': 'Bem madura e macia, sem caroço, em metades ou fatias grossas; a casca ajuda a segurar. Se estiver firme, cozinhe até amaciar. A partir de 9 meses, pedacinhos macios.',
  'food_abacaxi': 'Abacaxi',
  'prep_abacaxi': 'Bem maduro, sem casca e sem o miolo, em tiras longas e achatadas. A partir de 9 meses, pedacinhos macios. Nunca em cubos firmes nem em calda. É ácido: vermelhidão leve ao redor da boca é comum.',
  'food_coco': 'Coco',
  'prep_coco': 'Até 9 meses: só coco ralado bem fino e sem açúcar, misturado em papas ou frutas, ou leite de coco na comida. A partir de 9 meses: tirinhas finas e macias. Pedaços, lascas e chips só depois dos 18 meses.',
  'food_mirtilo': 'Mirtilo',
  'prep_mirtilo': '6 a 9 meses: amassado ou cozido até estourar, misturado em iogurte natural ou papa. A partir de 9 meses: achate cada um entre os dedos. Inteiro só quando a criança já mastiga bem, sempre com um adulto perto.',
  'food_framboesa': 'Framboesa',
  'prep_framboesa': 'Bem madura e macia: achate cada uma entre os dedos ou rasgue ao meio antes de oferecer, ou amasse na papa. Lave bem. A partir de 12 meses, inteira se a criança mastiga bem.',
  'food_amora': 'Amora',
  'prep_amora': 'Só bem madura e macia. Até 9 meses: amassada ou achatada entre os dedos. A partir de 9 meses: cortada em 4 no comprimento ou achatada. Amora firme ou grande nunca vai inteira.',
  'food_cereja': 'Cereja',
  'prep_cereja': 'Sempre sem caroço e cortada em 4 (ou achatada). Até 9 meses, também pode ser amassada e misturada em iogurte natural ou papa. Nunca inteira ou só ao meio: mesmo formato e risco da uva.',
  'food_tangerina': 'Tangerina',
  'prep_tangerina': 'Tire as sementes e a película de cada gomo. Até 9 meses: polpa amassada ou em pedaços achatados. A partir de 9 meses: pedacinhos da polpa. Gomo inteiro com película, só depois dos 18 meses.',
  'food_goiaba': 'Goiaba',
  'prep_goiaba': 'Bem madura e macia: tire a casca e todas as sementes (raspe a polpa com colher) e ofereça amassada ou em pedaços grandes e macios. Nunca com sementes.',
  'food_caqui': 'Caqui',
  'prep_caqui': 'Só bem maduro e mole: polpa raspada com colher ou gomos macios, sem sementes e sem a coroa. A partir de 9 meses, pedacinhos. Caqui firme escorrega e amarra a boca: espere amadurecer.',
  'food_damasco': 'Damasco',
  'prep_damasco': 'Fresco: bem maduro, sem caroço, em metades ou amassado. Seco: deixe de molho em água quente e pique bem fino, misturado na comida. Damasco seco inteiro, só depois dos 2 anos.',
  'food_banana_da_terra': 'Banana-da-terra',
  'prep_banana_da_terra': 'Sempre cozida, assada ou grelhada até ficar bem macia, em palitos grossos ou amassada. Crua é dura e indigesta. Sem açúcar e sem fritura.',
  'food_maracuja': 'Maracujá',
  'prep_maracuja': 'Só a polpa da fruta bem madura (casca enrugada), misturada em iogurte natural ou fruta amassada, sem açúcar. As sementes não costumam causar engasgo; coe se preferir.',
  'food_batata': 'Batata',
  'prep_batata': 'Cozida até ficar bem macia, em palitos grossos ou amassada com um fio de azeite. Sem adicionar sal. Batata frita e chips, não.',
  'food_espinafre': 'Espinafre',
  'prep_espinafre': 'Cozido ou refogado e picado bem fino, misturado em purês, arroz, omelete ou bolinhos. Folhas soltas podem grudar no céu da boca e causar ânsia, o que é normal.',
  'food_couve': 'Couve',
  'prep_couve': 'Sem o talo, refogada e picada bem fininha, misturada ao feijão, arroz ou purês. Folha crua ou em tiras grandes é difícil de mastigar.',
  'food_ervilha': 'Ervilha',
  'prep_ervilha': 'Bem cozida e achatada uma a uma, ou amassada em purê. A partir de 9 meses, com o movimento de pinça, pode ir levemente achatada. Inteira e firme é pequena e escorregadia.',
  'food_milho': 'Milho',
  'prep_milho': '6 a 12 meses: espiga cozida cortada em rodelas grossas, maiores que a boca do bebê, para roer. Grãos soltos só depois dos 12 meses, amassados ou na comida. Pipoca só depois dos 4 anos.',
  'food_pimentao': 'Pimentão',
  'prep_pimentao': 'Assado ou cozido até ficar bem macio, sem pele e sem sementes, em tiras largas. Cru, só em tiras bem finas depois dos 12 meses.',
  'food_berinjela': 'Berinjela',
  'prep_berinjela': 'Assada ou refogada em tiras grossas até ficar bem macia, com a casca, que ajuda a segurar. A partir de 9 meses, pedacinhos macios.',
  'food_quiabo': 'Quiabo',
  'prep_quiabo': 'Cozido inteiro até ficar macio e cortado ao meio no comprimento, ou picado na comida. Nunca em rodelas firmes. Assar em fogo alto diminui a baba.',
  'food_repolho': 'Repolho',
  'prep_repolho': 'Cozido até ficar bem macio e picado fino, misturado em outros pratos. Cru é difícil de mastigar.',
  'food_cebola': 'Cebola',
  'prep_cebola': 'Sempre bem cozida ou refogada e picada fino, como tempero da comida da família. Dá sabor sem precisar de sal. Anéis ou pedaços crus, não.',
  'food_alho': 'Alho',
  'prep_alho': 'Só cozido ou assado, ralado, picado bem fino ou amassado, como tempero da comida da família desde os 6 meses. Nunca dente inteiro cru. Ajuda o bebê a se acostumar com os sabores de casa.',
  'food_cogumelo': 'Cogumelo',
  'prep_cogumelo': 'Sempre bem cozido, nunca cru. 6 a 9 meses: cogumelos grandes em fatias grossas para segurar, ou picados fino na comida. Depois, pedacinhos. Só cogumelos comprados, nunca colhidos na natureza.',
  'food_mandioca': 'Mandioca',
  'prep_mandioca': 'Use só mandioca de mesa (aipim, macaxeira), descascada e cozida até ficar bem macia. Tire a fibra do meio e ofereça em palitos grossos ou amassada. Nunca crua.',
  'food_couve_bruxelas': 'Couve-de-bruxelas',
  'prep_couve_bruxelas': 'Cozida até ficar bem macia (amassa entre os dedos), cortada em 4 ou ao meio e levemente achatada. Assada com azeite fica mais saborosa. Crua ou durinha, não.',
  'food_mandioquinha': 'Mandioquinha',
  'prep_mandioquinha': 'Cozida até ficar bem macia, em palitos grossos ou purê cremoso. Leve e de fácil digestão, ótima para começar.',
  'food_carne_suina': 'Carne Suína',
  'prep_carne_suina': 'Cozinhe até desfiar, sem partes rosadas (lombo ou pernil), e ofereça em tiras grandes e macias ou desfiada. Rica em ferro e zinco. Evite presunto, bacon, linguiça e outros embutidos.',
  'food_peru': 'Peru',
  'prep_peru': 'Ofereça desfiado ou em tiras macias da coxa, que é mais suculenta. Evite embutidos como peito de peru.',
  'food_cordeiro': 'Cordeiro',
  'prep_cordeiro': 'Cozinhe lentamente até ficar bem macio, em tiras ou desfiado. Uma das carnes mais ricas em ferro.',
  'food_figado': 'Fígado',
  'prep_figado': 'Extremamente rico em ferro. Ofereça em pequenas quantidades, 1x por semana, bem cozido e amassado.',
  'food_tilapia': 'Tilápia',
  'prep_tilapia': 'Peixe branco suave, ideal para começar. Cozinhe bem, desfie e confira espinha por espinha.',
  'allergen_tilapia': 'Contém peixe, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_salmao': 'Salmão',
  'prep_salmao': 'Rico em ômega-3 para o cérebro. Asse ou cozinhe, desfie em lascas grandes e remova todas as espinhas.',
  'allergen_salmao': 'Contém peixe, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_sardinha': 'Sardinha',
  'prep_sardinha': 'Fresca ou em lata (em água, sem sal), amassada com as espinhas macias removidas. Cheia de ômega-3 e cálcio.',
  'allergen_sardinha': 'Contém peixe, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_atum': 'Atum',
  'prep_atum': 'Use atum light/claro em lata (bonito), em água e sem sal, desfiado e misturado a purê ou papa. No máximo 1–2 vezes por semana. Evite atum branco (albacora), bigeye e bifes de atum.',
  'allergen_atum': 'Contém peixe, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_tofu': 'Tofu',
  'prep_tofu': 'Ofereça o firme em palitos grossos, puro ou levemente grelhado. Fonte de proteína e cálcio.',
  'allergen_tofu': 'Contém soja, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_edamame': 'Edamame',
  'prep_edamame': 'Cozinhe bem e amasse cada grão antes de oferecer, ou sirva como pasta. Grãos inteiros são risco de engasgo.',
  'allergen_edamame': 'Contém soja, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_amendoim': 'Amendoim',
  'prep_amendoim': 'Só como pasta 100% amendoim, em camada fina ou diluída em papa. Nunca inteiro ou em pedaços antes dos 4 anos.',
  'allergen_amendoim': 'Alergênico principal. Introduzir cedo (por volta dos 6 meses) e manter 2–3x por semana reduz o risco de alergia. Comece com 1/4 de colher de chá de pasta diluída e observe por 2 horas. Eczema grave ou alergia a ovo: fale com o pediatra ANTES — pode precisar de teste e introdução já aos 4–6 meses.',
  'food_castanha_caju': 'Castanha de Caju',
  'prep_castanha_caju': 'Só como pasta fina diluída ou farinha polvilhada na comida. Castanha inteira é proibida antes dos 4 anos.',
  'allergen_castanha_caju': 'Contém oleaginosa (castanha), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Introduza cada castanha separadamente.',
  'food_amendoa': 'Amêndoa',
  'prep_amendoa': 'Como pasta fina diluída ou farinha de amêndoas em receitas. Nunca inteira ou em lascas antes dos 4 anos.',
  'allergen_amendoa': 'Contém oleaginosa (castanha), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Introduza cada castanha separadamente.',
  'food_nozes': 'Nozes',
  'prep_nozes': 'Como pasta fina ou trituradas até virar farinha, misturadas na comida. Inteiras só depois dos 4 anos.',
  'allergen_nozes': 'Contém oleaginosa (castanha), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Introduza cada castanha separadamente.',
  'food_gergelim': 'Gergelim (Tahine)',
  'prep_gergelim': 'Ofereça como tahine em camada fina no pão ou diluído em papas e purês.',
  'allergen_gergelim': 'Contém gergelim, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_arroz_integral': 'Arroz Integral',
  'prep_arroz_integral': 'Cozinhe até ficar bem macio, quase papa, e ofereça em bolinhos prensados. Tem mais arsênio que o branco: cozinhe em bastante água, escorra o excesso e alterne com outros cereais.',
  'food_polenta': 'Polenta',
  'prep_polenta': 'Sirva cremosa na colher ou firme em palitos grelhados. Sem queijo salgado no preparo.',
  'food_cuscuz': 'Cuscuz (milho ou trigo)',
  'prep_cuscuz': 'O cuscuz de milho (nordestino) não tem glúten; o marroquino é de trigo. Ofereça bem hidratado e úmido, na colher ou em bolinhos prensados, sem sal e sem manteiga salgada.',
  'allergen_cuscuz': 'Só o cuscuz marroquino (de trigo) é alergênico e contém glúten; o de milho não. Trigo: ofereça a partir dos 6 meses, pouca quantidade, um alimento novo por vez, e observe por 2 horas. Doença celíaca na família ou alergia conhecida: fale antes com o pediatra.',
  'food_tapioca': 'Tapioca',
  'prep_tapioca': 'Nenhuma fonte oficial fixa uma idade para a tapioca: vale a regra geral da introdução alimentar, a partir dos 6 meses (OMS, Ministério da Saúde). A massa é elástica e grudenta, e alimentos grudentos estão entre os que mais causam engasgo (CDC): faça fininha e macia, com recheio úmido (banana amassada, queijo). 6 a 9 meses: tiras largas; a partir de 9 meses, pedacinhos. Seca demais pode embolar na boca.',
  'food_cevada': 'Cevada',
  'prep_cevada': 'Cozinhe até ficar bem macia, em sopas e risotos. Contém glúten.',
  'allergen_cevada': 'A cevada contém glúten. Pode entrar a partir dos 6 meses, em pequena quantidade no início, um alimento novo por vez; observe por 2 horas. Doença celíaca na família, eczema grave ou alergia conhecida: fale antes com o pediatra.',
  'food_bulgur': 'Trigo Bulgur',
  'prep_bulgur': 'Cozinhe bem até ficar macio e úmido. Ótimo em bolinhos com legumes. Contém glúten.',
  'allergen_bulgur': 'Contém trigo (glúten), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Doença celíaca na família: converse com o pediatra.',
  'food_centeio': 'Pão de Centeio',
  'prep_centeio': 'Ofereça em tiras levemente tostadas. Miolo fresco demais pode embolar — prefira tostado. Contém glúten.',
  'allergen_centeio': 'O centeio contém glúten. Pode entrar a partir dos 6 meses, em pequena quantidade no início, um alimento novo por vez; observe por 2 horas. Doença celíaca na família, eczema grave ou alergia conhecida: fale antes com o pediatra.',
  'food_chia': 'Chia',
  'prep_chia': 'Sempre hidratada (deixe de molho 15 min) em papas, iogurte ou pudim. Seca pode irritar a garganta.',
  'food_linhaca': 'Linhaça',
  'prep_linhaca': 'Use moída, polvilhada em papas e frutas. A semente inteira não é digerida pelo bebê.',
  'food_pao_integral': 'Pão Integral',
  'prep_pao_integral': 'Tiras levemente tostadas são mais seguras que o miolo fresco. Escolha pães sem açúcar e com pouco sal.',
  'allergen_pao_integral': 'Contém trigo (glúten), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Doença celíaca na família: converse com o pediatra.',
  'food_queijo_cottage': 'Queijo Cottage',
  'prep_queijo_cottage': 'Escolha versões com menos sódio e sirva na colher ou misturado a frutas amassadas.',
  'allergen_queijo_cottage': 'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_ricota': 'Ricota',
  'prep_ricota': 'Cremosa e pobre em sódio. Sirva na colher, em camada no pão ou misturada a legumes.',
  'allergen_ricota': 'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_kefir': 'Kefir',
  'prep_kefir': 'Natural, sem açúcar, feito com leite pasteurizado, na colher ou misturado a frutas e papas. Não substitui leite materno ou fórmula como bebida antes de 1 ano.',
  'allergen_kefir': 'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_manteiga': 'Manteiga',
  'prep_manteiga': 'Use sem sal, para cozinhar legumes ou em camada fina no pão. Fonte de gordura boa para energia.',
  'allergen_manteiga': 'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'food_cream_cheese': 'Cream Cheese',
  'prep_cream_cheese': 'Em camada fina no pão ou como base cremosa com legumes. Prefira versões sem sal adicionado.',
  'allergen_cream_cheese': 'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  // App general
  'appTitle': 'Introdução Alimentar',
  'appSubtitle': 'Guia completo de BLW para seu bebê',

  // Navigation
  'home': 'Início',
  'foods': 'Alimentos',
  'foodDiary': 'Diário Alimentar',
  'diaryTab': 'Diário',
  'allergens': 'Alergênicos',
  'blwTips': 'Dicas de BLW',

  // Subtitles
  'foodsSubtitle': 'Descubra o que oferecer em cada fase',
  'diarySubtitle': 'Registre os alimentos introduzidos',
  'allergensSubtitle': 'Alimentos que pedem atenção',
  'tipsSubtitle': 'Aprenda as melhores práticas',
  'infoCardText':
      'A introdução alimentar começa por volta dos 6 meses, mantendo o aleitamento materno.',

  // Food categories
  'fruits': 'Frutas',
  'vegetables': 'Legumes e Verduras',
  'proteins': 'Proteínas',
  'grains': 'Cereais e Grãos',
  'dairy': 'Laticínios',

  // Age groups
  'sixMonths': '6 meses',
  'sevenMonths': '7 meses',
  'eightMonths': '8 meses',
  'nineMonths': '9 meses',
  'tenToTwelveMonths': '10-12 meses',
  'afterOneYear': 'Após 1 ano',
  'fromAge': 'A partir de {age}',

  // Acceptance
  'loved': 'Amou',
  'liked': 'Gostou',
  'neutral': 'Neutro',
  'disliked': 'Não gostou',
  'refused': 'Recusou',

  // Reactions
  'noReaction': 'Sem reação',
  'mildReaction': 'Leve',
  'moderateReaction': 'Moderada',
  'severeReaction': 'Severa',

  // Food detail
  'category': 'Categoria',
  'babyAge': 'Idade do bebê',
  'startTrialButton': 'Iniciar teste grátis',
  'notIntroducedYet': 'Ainda não introduzido',
  'tryNext': 'Experimente a seguir',
  'searchFoods': 'Buscar alimento...',
  'howToPrepare': 'Como preparar',
  'allergenWarning': 'Atenção: alergênico',
  'allergenDefaultInfo':
      'Este alimento pode causar reação alérgica. Na primeira vez, ofereça sozinho e em pequena quantidade e observe o bebê nas 2 horas seguintes. Se ele tolerar bem, continue oferecendo com regularidade.',
  'addToDiary': 'Registrar no Diário',

  // Food log
  'noRecordsYet': 'Nenhum registro ainda',
  'startRecording':
      'Comece a registrar os alimentos\nque seu bebê experimentou!',
  'addRecord': 'Adicionar Registro',
  'today': 'Hoje',
  'yesterday': 'Ontem',
  'deleteRecord': 'Excluir registro?',
  'deleteRecordConfirm': 'Deseja excluir o registro de {food}?',
  'cancel': 'Cancelar',
  'delete': 'Excluir',

  // Food log detail
  'details': 'Detalhes',
  'edit': 'Editar',
  'acceptance': 'Aceitação',
  'reaction': 'Reação',
  'deleteRecordButton': 'Excluir Registro',

  // Add food log
  'newRecord': 'Novo Registro',
  'food': 'Alimento',
  'selectFood': 'Selecione um alimento',
  'date': 'Data',
  'howWasAcceptance': 'Como foi a aceitação?',
  'anyReaction': 'Houve alguma reação?',
  'notes': 'Observações',
  'notesOptional': 'Observações (opcional)',
  'notesHint': 'Ex.: Comeu bem no almoço, fez careta no início...',
  'saveRecord': 'Salvar Registro',
  'recordSaved': 'Registro de {food} salvo!',

  // Allergens screen
  'allergenicFoods': 'Alimentos alergênicos',
  'whatAreAllergens': 'O que são alimentos alergênicos?',
  'allergensExplanation':
      'Ovo, amendoim, leite, trigo, soja, peixe, frutos do mar, castanhas e gergelim são os alimentos que mais causam alergia. Hoje se sabe que oferecê-los cedo, por volta dos 6 meses e junto com os outros alimentos, ajuda a prevenir alergias; adiar não protege. Introduza um por vez e, se correr bem, continue oferecendo algumas vezes por semana.\n\nBebê com eczema grave, alergia já diagnosticada ou que já teve reação: fale com o pediatra antes.',
  'howToIntroduce': 'Como introduzir',
  'step1': 'Ofereça um alergênico novo por vez, em casa, de manhã ou no começo da tarde e com o bebê saudável, para poder observar',
  'step2': 'Comece com pouco (cerca de 1/4 de colher de chá), misturado a um alimento que ele já come bem',
  'step3': 'Observe nas 2 horas seguintes e espere 2 a 3 dias antes de introduzir outro alergênico novo',
  'step4': 'Sinais de reação: manchas vermelhas ou urticária, inchaço nos lábios ou nos olhos, vômito, diarreia. Suspenda o alimento e fale com o pediatra',
  'step5': 'Dificuldade para respirar, chiado, inchaço na língua ou na garganta, tosse que não para, palidez ou moleza: é emergência. Ligue 192 (SAMU) na hora',

  // Tips screen
  'whenToStart': 'Quando começar?',
  'whenToStartContent':
      'A introdução alimentar começa por volta dos 6 meses (nunca antes dos 4 meses), mantendo o leite materno ou a fórmula. O bebê está pronto quando mostra todos estes sinais juntos:\n\n• Senta com pouco ou nenhum apoio e firma bem a cabeça\n• Mostra interesse pela comida\n• Pega objetos e leva à boca\n• Não empurra mais a comida para fora com a língua\n\nBebê prematuro, com atraso no desenvolvimento ou com dificuldade para engolir: combine o início com o pediatra.',
  'whatIsBLW': 'O que é BLW?',
  'whatIsBLWContent':
      'No BLW (Baby-Led Weaning), o bebê come sozinho, com as mãos, desde o início: você oferece alimentos seguros, no formato certo para a idade, e ele decide o que e quanto comer.\n\nIsso estimula a autonomia, a coordenação motora e a autorregulação do apetite.\n\nUm estudo com 206 bebês (BLISS, 2016) mostrou que, com formatos seguros e supervisão, o bebê não engasga mais do que com a papinha na colher. A Sociedade Brasileira de Pediatria lembra que o BLW não é o único jeito certo: você pode combinar os dois, deixando o bebê explorar com as mãos e oferecendo também na colher.',
  'howToCut': 'Como cortar os alimentos?',
  'howToCutContent':
      'Por volta dos 6 meses (o bebê pega com a mão inteira):\n• Palitos do tamanho do seu dedo, para ele segurar numa ponta e morder a outra\n• Macios a ponto de amassar entre o polegar e o indicador\n\nPor volta dos 9 meses (movimento de pinça):\n• Pedaços pequenos e macios, do tamanho de um grão-de-bico\n\nEm qualquer idade:\n• Uva, tomate-cereja e outros alimentos pequenos e redondos: sempre cortados em 4, no sentido do comprimento\n• Mirtilo e grão-de-bico: amassados\n• Legumes duros: cozidos até ficarem macios. Maçã e cenoura cruas: só raladas\n• Nunca em rodelas (salsicha, cenoura)',
  'chokingVsGag': 'Gag x engasgo',
  'chokingVsGagContent':
      'GAG (reflexo de ânsia): normal e protetor\n• É barulhento: o bebê tosse, faz ânsia, lacrimeja, pode ficar vermelho\n• Fique calmo e por perto e deixe que ele resolva\n• Não coloque o dedo na boca dele: isso pode empurrar o alimento\n\nENGASGO (via aérea bloqueada): emergência\n• É silencioso: não consegue chorar, tossir ou respirar direito\n• Pode fazer um som agudo; lábios, gengivas ou unhas ficam arroxeados\n\nSe o bebê (menor de 1 ano) engasgar:\n1. Peça ajuda e ligue para a emergência (SAMU 192)\n2. Deite-o de bruços sobre o seu antebraço, com a cabeça mais baixa que o tronco, segurando o queixo\n3. Dê até 5 golpes firmes entre as escápulas com a base da mão\n4. Vire-o de barriga para cima e faça até 5 compressões com 2 dedos no centro do peito, logo abaixo da linha dos mamilos\n5. Repita até o alimento sair ou a ajuda chegar. Se ele desmaiar, comece a RCP\n\nFaça um curso de primeiros socorros para bebês antes de começar.',
  'forbiddenFoods': 'Alimentos a evitar',
  'forbiddenFoodsContent':
      'ANTES DE 1 ANO\n• Mel, nem em receitas (risco de botulismo). O Guia Alimentar brasileiro recomenda esperar até os 2 anos\n• Leite de vaca como bebida (em preparações, no iogurte natural e no queijo pode)\n• Sal adicionado: separe a porção do bebê antes de salgar a comida da família\n• Suco, mesmo natural: ofereça a fruta\n\nANTES DE 2 ANOS\n• Açúcar e alimentos adoçados\n• Ultraprocessados: biscoito recheado, salgadinho, embutidos, refrigerante\n\nRISCO DE ENGASGO (pelo menos até os 4 anos)\n• Castanhas e amendoim inteiros (até os 5 anos): só moídos ou em pasta fina\n• Pipoca, bala dura, chiclete, marshmallow\n• Uva e tomate-cereja inteiros: corte em 4 no comprimento\n• Salsicha em rodelas; cenoura e maçã cruas em pedaços\n\nNUNCA PARA O BEBÊ\n• Ovo cru ou mole; carne, peixe e frutos do mar crus ou malpassados\n• Leite e queijo não pasteurizados\n• Peixes com muito mercúrio: cação (tubarão), espadarte, marlim, cavala-rei, atum-patudo\n• Bebida de arroz no lugar do leite',
  'importantTips': 'Dicas importantes',
  'importantTipsContent':
      '1. Ofereça o mesmo alimento várias vezes (10 a 15) antes de concluir que o bebê não gosta\n\n2. Não force: respeite os sinais de fome e saciedade\n\n3. Coma junto com o bebê: ele aprende por imitação\n\n4. Mantenha o ambiente calmo e sem distrações\n\n5. Ofereça água em copo aberto\n\n6. Até 1 ano, o leite materno ou a fórmula continua sendo a principal fonte de nutrição. A amamentação pode seguir até os 2 anos ou mais',
  'safety': 'Segurança à mesa',
  'safetyContent':
      '• Bebê sempre sentado ereto na cadeira de alimentação, de frente para você\n• Um adulto olhando o tempo todo: nunca deixe o bebê comendo sozinho\n• Nunca ofereça comida no carro, no carrinho, no bebê-conforto, com ele deitado ou andando\n• Sem telas nem brincadeiras durante a refeição\n• O bebê leva a comida à boca no ritmo dele: nunca coloque pedaços na boca dele\n• Teste a temperatura antes de oferecer\n• Faça um curso de primeiros socorros para bebês',
  'consultPediatrician':
      'Conteúdo informativo, baseado nas orientações do Ministério da Saúde, da Sociedade Brasileira de Pediatria, da OMS e da Academia Americana de Pediatria. Não substitui a orientação do pediatra do seu bebê: converse com ele antes de começar e sempre que tiver dúvidas.',
  'patience': 'Paciência e persistência',
  'patienceContent':
      'É normal o bebê recusar alimentos novos.\n\n• Ofereça o mesmo alimento de 10 a 15 vezes\n• Mude a forma de preparo\n• Dê intervalos de alguns dias\n• Não force: respeite os sinais do bebê\n• Cada bebê tem o seu ritmo\n• Comemore as pequenas conquistas\n\nPersistência com paciência é o que constrói uma boa relação com a comida.',
  'familyMeals': 'Refeições em família',
  'familyMealsContent':
      'Comer junto faz diferença!\n\n• O bebê aprende por imitação\n• Inclua o bebê nas refeições da família\n• Ofereça a mesma comida, separando a porção dele antes de pôr sal\n• Evite distrações como TV e celular\n• Crie um ambiente calmo e positivo\n• Faça da refeição um momento de conexão\n\nBebês que comem com a família tendem a aceitar melhor os alimentos.',
  'varietyTip': 'Variedade de Sabores',
  'varietyTipContent':
      'Quanto mais sabores, melhor!\n\n• Ofereça texturas diferentes\n• Varie as formas de preparo\n• Tempere com temperos naturais: alho, cebola, ervas e especiarias suaves (o Guia Alimentar do Ministério da Saúde recomenda)\n• Não esconda o sabor dos alimentos\n• Deixe o bebê explorar\n• Sem sal e sem açúcar adicionados\n\nBebês expostos a variedade desde cedo tendem a ser menos seletivos no futuro.',

  // Recipes
  'recipes': 'Receitas',
  'recipesSubtitle': 'Receitas fáceis e nutritivas para seu bebê',
  'recipe': 'Receita',
  'all': 'Todas',
  'breakfast': 'Café da Manhã',
  'lunch': 'Almoço',
  'dinner': 'Jantar',
  'snack': 'Lanche',
  'allergen': 'Alergênico',
  'ingredients': 'Ingredientes',
  'instructions': 'Modo de Preparo',
  'tip': 'Dica',
  'recipeMinAge': '{months}+ meses',
  'recipesSafetyNotice':
      'Sem sal, açúcar ou mel antes de 1 ano. Bebê sempre sentado e acompanhado. Um alergênico novo por vez.',

  // No foods message
  'noFoodsAvailable': 'Nenhum alimento disponível',
  'noFoodsForAge': 'para {age}',

  // Food names
  'food_banana': 'Banana',
  'food_abacate': 'Abacate',
  'food_manga': 'Manga',
  'food_pera': 'Pera',
  'food_mamao': 'Mamão',
  'food_melao': 'Melão',
  'food_melancia': 'Melancia',
  'food_maca': 'Maçã',
  'food_morango': 'Morango',
  'food_kiwi': 'Kiwi',
  'food_laranja': 'Laranja',
  'food_batata_doce': 'Batata-doce',
  'food_cenoura': 'Cenoura',
  'food_abobora': 'Abóbora',
  'food_chuchu': 'Chuchu',
  'food_brocolis': 'Brócolis',
  'food_couve_flor': 'Couve-flor',
  'food_abobrinha': 'Abobrinha',
  'food_vagem': 'Vagem',
  'food_beterraba': 'Beterraba',
  'food_inhame': 'Inhame',
  'food_tomate': 'Tomate',
  'food_pepino': 'Pepino',
  'food_frango': 'Frango',
  'food_carne_bovina': 'Carne Bovina',
  'food_gema_ovo': 'Gema de Ovo',
  'food_peixe': 'Peixe',
  'food_feijao': 'Feijão',
  'food_lentilha': 'Lentilha',
  'food_grao_de_bico': 'Grão-de-bico',
  'food_ovo_inteiro': 'Ovo Inteiro',
  'food_camarao': 'Camarão',
  'food_arroz': 'Arroz',
  'food_aveia': 'Aveia',
  'food_macarrao': 'Macarrão',
  'food_pao': 'Pão',
  'food_quinoa': 'Quinoa',
  'food_iogurte_natural': 'Iogurte Natural',
  'food_queijo': 'Queijo',
  'food_leite_vaca': 'Leite de Vaca',

  // Food preparations
  'prep_banana':
      'Banana madura em pedaço do comprimento de um dedo adulto, com um pouco de casca embaixo como alça (o bebê não come a casca), ou amassada. A partir de 9 meses, pedacinhos macios.',
  'prep_abacate':
      'Abacate maduro em fatias grossas ou gomos; se escorregar, passe em aveia moída ou deixe um pedaço da casca como alça. Também pode ser amassado na papa ou no pão.',
  'prep_manga':
      'Bem madura: em tiras largas com a casca como alça, ou o caroço grande descascado com pouca polpa, para o bebê roer. A partir de 9 meses, pedacinhos macios. Nunca em cubos firmes.',
  'prep_pera':
      'Só bem madura e macia (amassa com leve pressão dos dedos), em fatias grossas sem casca e sem sementes. Se estiver firme, cozinhe no vapor ou rale fino.',
  'prep_mamao': 'Mamão bem maduro, sem casca e sem sementes, em fatias grossas ou amassado. Se escorregar, passe em aveia moída. A partir de 9 meses, pedacinhos macios.',
  'prep_melao': 'Lave e escove a casca antes de cortar. Ofereça bem maduro, sem casca e sem sementes, em fatias longas e achatadas (meia-lua). A partir de 9 meses, pedaços finos do tamanho de um dedo.',
  'prep_melancia':
      'Tire todas as sementes. 6 a 9 meses: palitos grossos (largura de 2 dedos adultos), sem a casca, para o bebê segurar e chupar. A partir de 9 meses: pedacinhos pequenos. Nunca em bolinhas.',
  'prep_maca':
      'Cozida no vapor até amassar entre os dedos, em metades ou fatias grossas sem sementes, ou crua ralada fina. Crua só em fatias bem finas depois dos 12 meses; pedaços crus, só perto dos 2 anos.',
  'prep_morango': '6 a 9 meses: morangos grandes, maduros e macios, inteiros e sem as folhas, ou amassados. A partir de 9 meses: fatias finas ou em 4. Morango pequeno ou firme, sempre em 4. Lave bem.',
  'prep_kiwi': 'Bem maduro e macio, sem casca, em metades ou gomos grossos no sentido do comprimento. A partir de 9 meses: fatias finas ou pedacinhos; se escorregar, passe em aveia moída.',
  'prep_laranja':
      '6 a 9 meses: fatias grossas em meia-lua com a casca e sem sementes, para segurar e chupar. A partir de 9 meses: pedacinhos da polpa sem película, casca e sementes. Prefira a fruta ao suco.',
  'prep_batata_doce':
      'Cozida ou assada até ficar bem macia (amassa entre os dedos), em palitos grossos do tamanho de um dedo adulto, com ou sem casca, ou amassada. Fonte de vitamina A.',
  'prep_cenoura':
      'Cozida até amassar entre os dedos, em palitos grossos (largura de 2 dedos adultos) cortados no comprimento, ou amassada. Nunca crua em palitos ou rodelas. Crua ralada fina, só a partir de 9 meses e misturada.',
  'prep_abobora':
      'Cozida no vapor ou assada até ficar bem macia, sem sementes, em fatias grossas com a casca como alça ou amassada. Fica docinha e fácil de comer.',
  'prep_chuchu':
      'Sem casca e sem o caroço do meio, cozido até ficar bem macio, em palitos grossos ou amassado. Sabor suave, ótimo para começar.',
  'prep_brocolis':
      'Floretes grandes cozidos no vapor até ficarem bem macios, com o talo como alça para o bebê segurar. A partir de 9 meses, pedacinhos macios. Cru não.',
  'prep_couve_flor':
      'Floretes grandes cozidos no vapor até ficarem bem macios, com o talo como alça. A partir de 9 meses, pedacinhos macios. Crua não.',
  'prep_abobrinha':
      'Cozida no vapor, assada ou grelhada até ficar bem macia, em palitos grossos com a casca (ajuda a segurar). A partir de 9 meses, pedacinhos macios. Crua não.',
  'prep_vagem':
      'Retire as pontas e o fio e cozinhe até ficar bem macia (amassa entre os dedos). 6 a 9 meses: vagem inteira, para segurar. A partir de 9 meses, pedacinhos. Nunca crua ou durinha.',
  'prep_beterraba':
      'Cozida ou assada até ficar bem macia, sem casca, em palitos grossos ou gomos, ou amassada. Nunca crua em pedaços. Pode deixar o xixi e o cocô avermelhados: é normal.',
  'prep_inhame':
      'Sempre bem cozido (cru irrita a boca e a garganta), sem casca, amassado ou em palitos macios. Descasque com luvas se a pele coçar.',
  'prep_tomate':
      '6 a 9 meses: tomate grande e maduro em gomos grossos, para segurar e chupar. A partir de 9 meses: pedacinhos ou fatias finas. Tomate-cereja, sempre cortado em 4 no comprimento.',
  'prep_pepino': '6 a 9 meses: pepino cortado ao meio no comprimento, sem sementes, em pedaço comprido para o bebê roer. A partir de 9 meses: fatias finas em meia-lua. Nunca em cubos ou rodelas grossas.',
  'prep_frango':
      'Cozinhe até ficar macio e sem partes rosadas. 6–9 meses: coxa grande sem pele e sem ossinhos soltos, ou desfiado fino misturado a algo úmido. 9+ meses: pedacinhos macios. Sem sal.',
  'prep_carne_bovina':
      'Cozinhe até desmanchar (panela de pressão ou cozimento lento). 6–9 meses: tiras grandes, do tamanho de dois dedos, para chupar, ou desfiada/moída misturada ao purê. 9+ meses: pedacinhos macios. Sem sal.',
  'prep_gema_ovo':
      'Hoje se recomenda oferecer o ovo inteiro (gema e clara) bem cozido desde os 6 meses. Gema firme amassada com leite materno, ou omelete bem passada em tiras. Nunca mole, mal passada ou crua.',
  'prep_peixe':
      'Escolha peixes com pouco mercúrio: tilápia, salmão, sardinha, pescada, merluza, truta. Cozinhe bem, desfie em lascas e confira as espinhas. Nunca cação (é tubarão), espadarte, marlim ou cavala-rei.',
  'prep_feijao':
      'Cozinhe bem e ofereça os grãos amassados, não só o caldo (o caldo tem pouco nutriente). 9+ meses: grãos macios achatados um a um com o garfo. Tempere com cebola, alho e ervas, sem sal.',
  'prep_lentilha': 'Cozinhe até desmanchar e ofereça amassada, em purê grosso ou em bolinhos macios. Rica em ferro: sirva com uma fruta rica em vitamina C para melhorar a absorção.',
  'prep_grao_de_bico':
      'Até 9 meses: amassado ou como homus sem sal. 9–12 meses: bem cozido e achatado um a um com o garfo. Inteiro só depois de 1 ano, quando já mastiga bem, e com supervisão.',
  'prep_ovo_inteiro':
      'Pode entrar aos 6 meses, sempre bem cozido: omelete bem passada em tiras ou ovo cozido duro em quartos ou amassado. Gema e clara firmes, nunca moles. Depois de tolerado, ofereça algumas vezes por semana.',
  'prep_camarao':
      'Sempre bem cozido, nunca cru. 6–9 meses: picado bem fino e misturado a algo macio, ou em bolinho. 9+ meses: pedacinhos cortados no comprimento. Nunca em rodelas nem inteiro.',
  'prep_arroz':
      'Cozinhe bem macio e ofereça em bolinhos prensados ou amassado com feijão. Por causa do arsênio, cozinhe em bastante água, escorra o excesso e alterne com outros cereais (aveia, milho, quinoa).',
  'prep_aveia':
      'Cozinhe com água, leite materno ou fórmula até virar um mingau grosso, que o bebê pega com a mão ou com colher pré-carregada. Também em panquecas macias sem açúcar.',
  'prep_macarrao':
      'Cozinhe até ficar bem macio (um pouco além do al dente). Formatos grandes como fusilli e penne são fáceis de segurar; para 9+ meses, pedacinhos curtos. Sem sal na água.',
  'prep_pao':
      'Tiras levemente torradas, do tamanho de um dedo, com algo úmido por cima (abacate, homus, ricota). Escolha pão com pouco sal e sem açúcar. Confira no rótulo se tem leite, ovo ou gergelim.',
  'prep_quinoa':
      'Lave bem antes de cozinhar (tira o amargor) e cozinhe até ficar macia. Ofereça na colher pré-carregada, misturada a purês ou em bolinhos prensados que o bebê segura.',
  'prep_iogurte_natural':
      'Integral, natural e sem açúcar, desde os 6 meses. Na colher pré-carregada ou misturado a fruta amassada. Evite iogurtes infantis adoçados e bebidas lácteas.',
  'prep_queijo':
      'Só pasteurizado e com pouco sal (muçarela, minas frescal industrializado). Cubos e pedaços grandes ou duros são risco de engasgo para crianças pequenas (CDC): ofereça ralado, derretido ou em fatias finas. Evite brie, camembert e queijos curados salgados.',
  'prep_leite_vaca':
      'Como bebida, só depois de 1 ano: integral, pasteurizado, no copo, até uns 400–500 ml por dia. Antes de 1 ano, só em pequena quantidade em preparações (purê, mingau). Nunca substitui leite materno ou fórmula.',

  // Allergen info
  'allergen_gema_ovo':
      'Contém ovo, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'allergen_peixe':
      'Contém peixe, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'allergen_ovo_inteiro': 'Contém ovo, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'allergen_camarao':
      'Contém crustáceo (frutos do mar), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'allergen_aveia':
      'A aveia em si não é um alergênico comum, mas costuma vir contaminada com trigo e entra na lista de cereais com glúten. Pode entrar aos 6 meses. Em caso de doença celíaca na família, fale com o pediatra e use aveia certificada sem glúten.',
  'allergen_macarrao': 'Contém trigo (glúten), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Doença celíaca na família: converse com o pediatra.',
  'allergen_pao': 'Contém trigo (glúten), um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra. Doença celíaca na família: converse com o pediatra.',
  'allergen_iogurte_natural':
      'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'allergen_queijo':
      'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',
  'allergen_leite_vaca':
      'Contém proteína do leite de vaca, um alergênico comum. Ofereça cedo (por volta dos 6 meses), em pequena quantidade, um alergênico novo por vez, de preferência pela manhã. Observe por 2 horas (urticária, inchaço, vômitos). Se tolerar, mantenha na rotina. Eczema grave ou alergia já conhecida: fale antes com o pediatra.',

  // Gallery and photos
  'gallery': 'Galeria',
  'noPhotosYet': 'Nenhuma foto ainda',
  'addPhotosHint': 'Adicione fotos do seu bebê\nexperimentando novos alimentos!',
  'unlimitedPhotos': 'Fotos ilimitadas',
  'upgradeToPremium': 'Atualize para Premium',
  'shareGalleryText': 'Veja as fotos da introdução alimentar do meu bebê!',
  'sharePhotoText': 'Meu bebê experimentando {food}!',
  'deletePhoto': 'Excluir foto?',
  'deletePhotoConfirm': 'Deseja excluir esta foto?',
  'addPhoto': 'Adicionar foto',
  'takePhoto': 'Tirar foto',
  'chooseFromGallery': 'Escolher da galeria',
  'photos': 'Fotos',
  'photoLimitReached': 'Limite de fotos atingido. Atualize para Premium!',

  // Premium
  'youArePremium': 'Você é Premium!',
  'premiumActiveDescription': 'Aproveite todos os recursos ilimitados do app.',
  'validUntil': 'Válido até',
  'goBack': 'Voltar',
  'goPremium': 'Seja Premium',
  'premiumDescription': 'Desbloqueie todos os recursos e apoie o desenvolvimento do app.',
  'monthlyPlan': 'Mensal',
  'monthlyPlanDescription': 'R\$ 9,90/mês',
  'yearlyPlan': 'Anual',
  'yearlyPlanDescription': 'R\$ 59,90/ano - Economize 50%',
  'lifetimePlan': 'Vitalício',
  'lifetimePlanDescription': 'Pague uma vez, use para sempre',
  'restorePurchases': 'Restaurar compras',
  'purchaseDisclaimer': 'O pagamento será processado pela sua conta da loja de aplicativos.',
  'featureUnlimitedPhotos': 'Fotos ilimitadas',
  'featureMoreRecipes': 'Mais receitas por alimento',
  'featureNoAds': 'Sem anúncios',
  'featurePrioritySupport': 'Suporte prioritário',
  'mostPopular': 'Mais Popular',
  'purchaseSuccess': 'Compra realizada com sucesso!',
  'timesOffered': '{count}x oferecido',
  'neverOffered': 'Nunca oferecido',

  // Celebration
  'firstTime': 'Primeira vez!',
  'addedToDiary': 'foi adicionado ao diário do bebê!',
  'tapToContinue': 'Continuar',

  // Home screen
  'quickActions': 'Ações Rápidas',
  'addRecordSubtitle': 'Registre um novo alimento',
  'progress': 'Progresso',
  'foodsTried': 'Alimentos\nExperimentados',
  'totalRecords': 'Total de\nRegistros',
  'photosSaved': 'Fotos\nSalvas',
  'recentActivity': 'Atividade Recente',
  'foodsTriedOf': '{tried} de {total}',

  // Onboarding
  'onboardingTitle2': 'Descubra Alimentos',
  'onboardingDesc2': 'Saiba o que oferecer em cada fase, no formato e na textura seguros para a idade do bebê.',
  'onboardingTitle3': 'Registre Tudo',
  'onboardingDesc3': 'Anote a aceitação e as reações e tire fotos para acompanhar a evolução.',
  'getStarted': 'Começar',
  'next': 'Próximo',
  'bestValueBadge': 'MELHOR VALOR',

  // Tips screen sections
  'sectionGettingStarted': 'Primeiros Passos',
  'sectionSafety': 'Segurança',
  'sectionPracticalTips': 'Dicas Práticas',
  'sectionNutrition': 'Nutrição',

  // Paywall / Premium
  'paywallTitle': 'Desbloqueie o BLW Pro',
  'paywallSubtitle': 'Receitas, PDF e fotos ilimitadas para a introdução alimentar',
  'paywallFeatureDiary': 'Registre todas as refeições do bebê',
  'paywallFeature1': 'Exporte o diário completo em PDF',
  'paywallFeature2': 'Receitas exclusivas para cada fase',
  'paywallFeature3': 'Fotos ilimitadas em cada registro',
  'paywallFeature4': 'Sem anúncios, para sempre',
  'planWeekly': 'Semanal',
  'planYearly': 'Anual',
  'perWeek': '/semana',
  'perYear': '/ano',
  'freeTrialBadge': '3 dias grátis',
  'trialNote': '3 dias grátis, depois o valor do plano. Renovação automática, cancele quando quiser.',
  'continueButton': 'Continuar',
  'privacyPolicy': 'Privacidade',
  'termsOfUse': 'Termos',
  'restoreSuccess': 'Compra restaurada com sucesso',
  'restoreNone': 'Nenhuma compra para restaurar',
  'restoringPurchases': 'Restaurando compras',
  'premiumActiveTag': 'PREMIUM ATIVO',
  'premiumActiveTagHint': 'Premium ativo. Toque para ver sua assinatura',
  'premiumActiveTitle': 'Premium ativo',
  'premiumOwnedSubtitle': 'Obrigado por apoiar o BLW! Tudo liberado para acompanhar a introdução alimentar.',
  'manageSubscription': 'Gerenciar assinatura',
  'rateApp': 'Avaliar o app',
  'freeTrialDay': '{n} dia grátis',
  'freeTrialDays': '{n} dias grátis',
  'freeTrialMonth': '{n} mês grátis',
  'freeTrialMonths': '{n} meses grátis',
  'purchaseUnavailable': 'Loja indisponível no momento. Tente novamente.',
  'premiumFeatureTitle': 'Recurso Premium',
  'recipesPremiumSubtitle': 'Receitas exclusivas para cada fase do bebê',
  'weeklyEquivalent': '{price}/sem',
  'logMealPromptTitle': 'Registrar refeição?',
  'logMealPromptMessage': 'Quer cadastrar o que o bebê está comendo?',
  'logMealPromptYes': 'Cadastrar',
  'logMealPromptNo': 'Só salvar na galeria',

  // Per-food safety notes (choking risk, how to offer)
  'safety_manga': 'Manga firme é escorregadia: ofereça só bem madura e nunca em cubos.',
  'safety_pera': 'Pera crua firme é risco de engasgo: cozinhe ou rale antes.',
  'safety_melao': 'Nunca em bolinhas ou cubos: melão firme é risco de engasgo.',
  'safety_melancia':
      'Sem sementes, e nada de bolinhas ou cubinhos antes dos 9 meses: risco de engasgo.',
  'safety_maca': 'Maçã crua em pedaços é um dos principais riscos de engasgo.',
  'safety_morango': 'Morango pequeno e firme inteiro é risco de engasgo: corte em 4.',
  'safety_kiwi': 'Kiwi firme é escorregadio: ofereça só bem maduro e macio.',
  'safety_laranja': 'Gomo inteiro com película é escorregadio: risco de engasgo antes dos 18 meses.',
  'safety_cenoura': 'Cenoura crua (palito, rodela ou minicenoura) é risco alto de engasgo.',
  'safety_vagem': 'Vagem crua ou mal cozida é dura: risco de engasgo.',
  'safety_beterraba': 'Beterraba crua em pedaços é dura: risco de engasgo.',
  'safety_inhame': 'Nunca cru: contém cristais irritantes que só o cozimento elimina.',
  'safety_tomate': 'Tomate-cereja inteiro ou só ao meio é risco alto de engasgo.',
  'safety_pepino': 'Pepino é firme e escorregadio: nunca em cubos ou rodelas grossas.',
  'safety_uva': 'Nunca inteira ou só ao meio antes dos 4 anos.',
  'safety_pessego': 'Pêssego firme escorrega: cozinhe antes de oferecer.',
  'safety_ameixa': 'Sempre sem caroço; ameixa seca, só hidratada e picada fino.',
  'safety_abacaxi': 'Cubos firmes de abacaxi são risco de engasgo.',
  'safety_coco': 'Pedaços e lascas de coco maduro são duros: risco de engasgo.',
  'safety_mirtilo':
      'Mirtilo inteiro é redondo e firme: órgãos de saúde o consideram risco até os 4 anos.',
  'safety_framboesa': 'Achate antes: fruta pequena inteira pode engasgar.',
  'safety_amora': 'Amora inteira e firme é risco de engasgo: achate ou corte em 4.',
  'safety_cereja': 'Nunca inteira nem só ao meio; sempre sem caroço.',
  'safety_tangerina': 'Gomo inteiro com película escorrega: risco de engasgo.',
  'safety_goiaba': 'As sementes da goiaba são pequenas e duras: retire todas.',
  'safety_caqui': 'Caqui firme é escorregadio: só bem maduro.',
  'safety_damasco': 'Fruta seca inteira é dura e grudenta: risco de engasgo.',
  'safety_maracuja': 'Fruta verde e casca podem ser tóxicas: use só maracujá maduro.',
  'safety_ervilha': 'Ervilha inteira e firme pode engasgar: achate antes.',
  'safety_milho':
      'Grão de milho solto é risco de engasgo antes dos 12 meses; pipoca, até os 4 anos.',
  'safety_pimentao': 'Pimentão cru em pedaços é firme: risco de engasgo.',
  'safety_quiabo': 'Rodelas de quiabo são redondas e firmes: risco de engasgo.',
  'safety_alho':
      'Alho caseiro conservado em óleo: só na geladeira e por até 4 dias (risco de botulismo).',
  'safety_cogumelo': 'Nunca cru nem colhido na natureza; pedaços borrachudos podem engasgar.',
  'safety_mandioca': 'Nunca crua nem mandioca-brava: contém toxinas que só o cozimento elimina.',
  'safety_couve_bruxelas': 'Couve-de-bruxelas crua ou mal cozida é firme: risco de engasgo.',
  'safety_nectarina': 'Nectarina firme escorrega: cozinhe antes de oferecer.',
  'safety_lichia':
      'Caroço tóxico e fruta redonda e escorregadia: risco alto de engasgo. Nunca verde.',
  'safety_graviola': 'As sementes da graviola são tóxicas e duras: retire todas.',
  'safety_rabanete': 'Rabanete cru é firme e crocante: risco de engasgo.',
  'safety_aspargo': 'Aspargo cru ou mal cozido é fibroso: risco de engasgo.',
  'safety_funcho': 'Funcho cru é duro e fibroso: risco de engasgo.',
  'safety_ervilha_torta': 'Crua é dura e fibrosa: risco de engasgo.',
  'safety_frango':
      'Retire pele, cartilagens e ossinhos soltos; carne seca e fibrosa é difícil de engolir.',
  'safety_carne_bovina':
      'Cubos de carne duros são risco de engasgo; a carne deve desmanchar entre os dedos.',
  'safety_gema_ovo': 'Ovo sempre bem cozido, com gema e clara firmes (risco de salmonela).',
  'safety_peixe': 'Cação é carne de tubarão: tem muito mercúrio e não deve ser dado a crianças.',
  'safety_grao_de_bico':
      'Grão de bico inteiro é pequeno, redondo e firme: risco de engasgo para bebês.',
  'safety_ovo_inteiro': 'Nunca ovo cru ou mole (salmonela); atenção a massas e cremes com ovo cru.',
  'safety_camarao':
      'Textura borrachuda e formato redondo: camarão inteiro ou em rodelas é alto risco de engasgo.',
  'safety_salmao': 'Nunca salmão cru (sushi) ou defumado: risco de listeria e muito sal.',
  'safety_atum': 'Atum branco, bigeye e bifes de atum têm mais mercúrio: prefira o light em lata.',
  'safety_amendoim':
      'Castanha inteira ou em pedaços e bolotas de pasta são risco de engasgo: só pasta fina ou farinha.',
  'safety_castanha_caju':
      'Castanha inteira ou em pedaços e bolotas de pasta são risco de engasgo: só pasta fina ou farinha.',
  'safety_amendoa':
      'Castanha inteira ou em pedaços e bolotas de pasta são risco de engasgo: só pasta fina ou farinha.',
  'safety_nozes':
      'Castanha inteira ou em pedaços e bolotas de pasta são risco de engasgo: só pasta fina ou farinha.',
  'safety_castanha_para':
      'Uma castanha-do-pará tem ~70–90 mcg de selênio; o limite seguro de 7–12 meses é 60 mcg/dia.',
  'safety_pistache':
      'Castanha inteira ou em pedaços e bolotas de pasta são risco de engasgo: só pasta fina ou farinha.',
  'safety_macadamia':
      'Castanha inteira ou em pedaços e bolotas de pasta são risco de engasgo: só pasta fina ou farinha.',
  'safety_arroz':
      'Arroz absorve arsênio: alterne com outros cereais e não use bebida de arroz no lugar do leite.',
  'safety_pao':
      'Miolo fresco e macio vira uma bola grudenta na boca: prefira tiras levemente torradas.',
  'safety_arroz_integral':
      'Arroz absorve arsênio: alterne com outros cereais e não use bebida de arroz no lugar do leite.',
  'safety_centeio':
      'Miolo fresco e macio vira uma bola grudenta na boca: prefira tiras levemente torradas.',
  'safety_pao_integral':
      'Miolo fresco e macio vira uma bola grudenta na boca: prefira tiras levemente torradas.',
  'safety_queijo':
      'Cubos e palitos firmes de queijo são risco de engasgo; ofereça ralado ou em fatia fina.',
  'safety_leite_vaca':
      'O ideal é até uns 500 ml por dia. Leite em excesso tira o apetite, e acima de ~700 ml/dia o risco de anemia por falta de ferro sobe.',
  'safety_queijo_fresco': 'Queijo de leite cru (artesanal, de feira) não é seguro para bebês.',
  'food_uva_passa': 'Uva-passa',
  'prep_uva_passa':
      'Deixe de molho em água quente por 15 minutos e pique bem fino, amasse ou bata, misturada em papa ou iogurte natural. Inteira, só por volta dos 2 anos, poucas por vez.',
  'safety_uva_passa': 'Uva-passa inteira é dura e grudenta: risco alto de engasgo.',
  'food_azeitona': 'Azeitona',
  'prep_azeitona':
      'Sempre sem caroço. 6 a 9 meses: picada bem fino ou em pasta, misturada na comida ou no pão. Depois, rodelas finas. Inteira só depois dos 2 anos. É salgada: pouca quantidade.',
  'safety_azeitona':
      'Azeitona inteira é redonda e escorregadia, e pode ter caroço: risco alto de engasgo.',
  'food_jabuticaba': 'Jabuticaba',
  'prep_jabuticaba':
      'Retire a casca e o caroço e ofereça só a polpa, amassada ou misturada em iogurte natural. Nunca inteira: tem o tamanho e o formato de uma uva.',
  'safety_jabuticaba': 'Jabuticaba inteira é como uva: risco alto de engasgo.',
  'food_roma': 'Romã',
  'prep_roma':
      '6 a 12 meses: sementes amassadas ou esmagadas, misturadas em iogurte natural ou papa. Sementes inteiras só depois dos 12 meses, se a criança mastiga bem, poucas por vez.',
  'safety_roma': 'Sementes inteiras são pequenas e escorregadias: amasse antes dos 12 meses.',
  'food_aipo': 'Salsão (aipo)',
  'prep_aipo':
      'Tire os fios e cozinhe até ficar bem macio, em meias-luas finas misturadas na comida. Cru, só em lascas bem finas depois dos 12 meses. Palitos crus, só perto dos 2 anos.',
  'safety_aipo': 'Salsão cru é duro e fibroso: risco alto de engasgo.',
  'food_mel': 'Mel',
  'prep_mel':
      'Proibido antes de 1 ano, nem cozido ou assado em bolos e pães: risco de botulismo infantil, e os esporos resistem ao calor (SBP, CDC). O Ministério da Saúde vai além e recomenda não oferecer açúcar, inclusive mel, antes dos 2 anos. Depois disso, pouca quantidade e de vez em quando.',
  'safety_mel': 'Mel antes de 1 ano pode causar botulismo infantil, que é grave. Nunca antes de 1 ano; o Guia Alimentar do Ministério da Saúde recomenda esperar até os 2 anos.',
  'food_salsicha': 'Salsicha e embutidos',
  'prep_salsicha':
      'Embutidos são ultraprocessados, com muito sal e nitritos: o Ministério da Saúde orienta não oferecer antes dos 2 anos. Vale para linguiça, presunto e mortadela. Depois, raramente, bem cozida e cortada no comprimento em tiras finas. Nunca em rodelas.',
  'safety_salsicha':
      'Salsicha em rodelas é uma das principais causas de morte por engasgo em crianças pequenas.',
  'food_pipoca': 'Pipoca',
  'prep_pipoca':
      'Não ofereça antes dos 4 anos: casca e grãos não estourados podem ir para a via aérea. Para bebês, use milho em polenta, cuscuz de milho ou espiga cozida raspada.',
  'safety_pipoca': 'Pipoca está na lista de alimentos de engasgo da AAP até os 4 anos.',
  'food_biscoito_arroz': 'Biscoito de arroz',
  'prep_biscoito_arroz':
      'Escolha os finos, sem sal e sem açúcar, que derretem com saliva; quebre em tiras ou passe uma pasta úmida por cima. Ofereça de vez em quando, não todo dia, por causa do arsênio do arroz.',
  'safety_biscoito_arroz':
      'Pedaços secos e duros podem engasgar; nunca versões com xarope de arroz ou cobertura doce.',
  'food_bebidas_vegetais': 'Bebidas vegetais (arroz, aveia, amêndoa, soja)',
  'prep_bebidas_vegetais':
      'Antes de 1 ano, só em preparações e em pequena quantidade. Depois, como bebida, só soja enriquecida com cálcio, sem açúcar, com orientação do pediatra. Bebida de arroz: nunca antes dos 5 anos.',
  'safety_bebidas_vegetais':
      'Bebidas vegetais não substituem leite materno ou fórmula; a de arroz tem arsênio.',
  'allergen_bebidas_vegetais':
      'Bebidas de soja e de amêndoa contêm alergênicos (soja, oleaginosas). Introduza o alimento de origem antes, um por vez, e observe por 2 horas. Alergia conhecida: fale com o pediatra.',

  // Safety guide (tips, allergens, onboarding, food detail)
  'safetyReadinessTitle': 'O bebê está pronto?',
  'safetyReadinessIntro': 'Comece por volta dos 6 meses, quando estes sinais aparecerem juntos:',
  'safetyReadinessItem1': 'Senta com pouco ou nenhum apoio',
  'safetyReadinessItem2': 'Firma bem a cabeça e o pescoço',
  'safetyReadinessItem3': 'Mostra interesse pela comida e abre a boca quando ela chega perto',
  'safetyReadinessItem4': 'Pega objetos e leva à boca sozinho',
  'safetyReadinessItem5': 'Não empurra mais a comida para fora com a língua',
  'safetyReadinessFooter':
      'Nunca antes dos 4 meses. Morder as mãos ou acordar à noite não são sinais de prontidão. Bebê prematuro, com atraso no desenvolvimento ou dificuldade para engolir: converse antes com o pediatra.',
  'safetyGagChokeTitle': 'Gag x engasgo',
  'safetyGagTitle': 'Gag: normal e protetor',
  'safetyGagItem1': 'É barulhento: o bebê tosse, faz ânsia, lacrimeja e pode ficar vermelho',
  'safetyGagItem2':
      'Acontece muito nas primeiras semanas: é assim que ele aprende a mastigar e engolir',
  'safetyGagItem3': 'Fique calmo e por perto, e deixe que ele resolva',
  'safetyGagItem4': 'Não coloque o dedo na boca dele: isso pode empurrar o alimento',
  'safetyChokeTitle': 'Engasgo: emergência',
  'safetyChokeItem1': 'É silencioso: o bebê não consegue chorar, tossir ou respirar direito',
  'safetyChokeItem2': 'Pode fazer um som agudo ou nenhum som',
  'safetyChokeItem3': 'Lábios, gengivas ou unhas ficam arroxeados; o olhar é de pânico',
  'safetyChokeStepsTitle': 'Se o bebê engasgar (menor de 1 ano)',
  'safetyChokeStep1':
      'Se ele está tossindo forte ou chorando, deixe tossir e fique junto. Não bata nas costas nem ponha o dedo na boca',
  'safetyChokeStep2':
      'Se não consegue tossir, chorar ou respirar: peça ajuda e ligue para a emergência (SAMU 192)',
  'safetyChokeStep3':
      'Deite-o de bruços sobre o seu antebraço, com a cabeça mais baixa que o tronco, segurando o queixo',
  'safetyChokeStep4': 'Dê até 5 golpes firmes entre as escápulas com a base da mão',
  'safetyChokeStep5':
      'Vire-o de barriga para cima e faça até 5 compressões com 2 dedos no centro do peito, logo abaixo da linha dos mamilos',
  'safetyChokeStep6': 'Repita até o alimento sair ou a ajuda chegar. Se ele desmaiar, comece a RCP',
  'safetyGagChokeCourse':
      'Faça um curso de primeiros socorros para bebês antes de começar a introdução alimentar. Ler não substitui praticar.',
  'safetyGagChokeReassurance':
      'Com formatos seguros e supervisão, bebês em BLW não engasgam mais do que bebês alimentados na colher (estudo BLISS, 2016).',
  'safetySetupTitle': 'Refeição segura',
  'safetySetupItem1':
      'Sempre sentado ereto na cadeira de alimentação, com o cinto afivelado, de frente para você',
  'safetySetupItem2':
      'Um adulto olhando o tempo todo: nunca deixe o bebê comendo sozinho, nem por um minuto',
  'safetySetupItem3':
      'Nunca no carro, no carrinho, no bebê-conforto, deitado, engatinhando ou andando',
  'safetySetupItem4': 'Sem telas nem brincadeiras: atenção total na refeição',
  'safetySetupItem5':
      'O bebê leva a comida à boca no ritmo dele. Nunca coloque pedaços na boca dele nem apresse',
  'safetySetupItem6': 'Ofereça só formatos adequados à idade e teste a temperatura antes',
  'safetyShapesTitle': 'Formatos seguros por idade',
  'safetyShapesSquishTest':
      'Teste do dedo: o alimento amassa fácil entre o seu polegar e o indicador? Então está macio o bastante.',
  'safetyShapesSixTitle': 'Por volta dos 6 meses',
  'safetyShapesSixItem1':
      'Palitos ou tiras do tamanho do seu dedo: o bebê segura numa ponta e morde a outra',
  'safetyShapesSixItem2': 'Macios o bastante para amassar entre o polegar e o indicador',
  'safetyShapesSixItem3':
      'Pedaços grandes são mais seguros que pequenos nesta fase: o bebê ainda pega com a mão inteira',
  'safetyShapesNineTitle': 'Por volta dos 9 meses (movimento de pinça)',
  'safetyShapesNineItem1': 'Pedaços pequenos e macios, do tamanho de um grão-de-bico',
  'safetyShapesNineItem2': 'Carnes desfiadas ou bem picadinhas',
  'safetyShapesAnyTitle': 'Em qualquer idade',
  'safetyShapesAnyItem1':
      'Uva, tomate-cereja, azeitona e outros alimentos pequenos e redondos: sempre em 4, no comprimento',
  'safetyShapesAnyItem2': 'Mirtilo, grão-de-bico e feijão: amassados',
  'safetyShapesAnyItem3': 'Legumes duros (cenoura, brócolis, batata): cozidos até ficarem macios',
  'safetyShapesAnyItem4': 'Maçã e cenoura cruas: só raladas finas, ou cozidas em fatias',
  'safetyShapesAnyItem5':
      'Pasta de amendoim ou de castanhas: em camada fina ou diluída, nunca às colheradas',
  'safetyShapesAnyItem6': 'Retire sementes, caroços, espinhas e ossinhos',
  'safetyShapesAnyItem7': 'Nunca em rodelas (salsicha, cenoura, banana firme)',
  'safetyShapesExamplesTitle': 'Exemplos aos 6 meses',
  'safetyShapesExamplesItem1': 'Melancia: palito grande e sem sementes',
  'safetyShapesExamplesItem2': 'Banana: metade com um pedaço da casca como cabo',
  'safetyShapesExamplesItem3': 'Brócolis: floretes grandes cozidos, com o talo como cabo',
  'safetyShapesExamplesItem4': 'Ovo: omelete em tiras ou ovo bem cozido em quartos',
  'safetyShapesExamplesItem5': 'Carne: tiras grandes e macias para chupar, ou desfiada',
  'safetyAvoidTitle': 'O que evitar e até quando',
  'safetyAvoidBefore1Title': 'Antes de 1 ano',
  'safetyAvoidBefore1Item1':
      'Mel, nem em receitas: risco de botulismo. O Guia Alimentar brasileiro recomenda esperar até os 2 anos',
  'safetyAvoidBefore1Item2':
      'Leite de vaca como bebida principal (em preparações, no iogurte natural e no queijo pode)',
  'safetyAvoidBefore1Item3':
      'Sal adicionado: separe a porção do bebê antes de salgar a comida da família',
  'safetyAvoidBefore1Item4': 'Suco, mesmo natural: ofereça a fruta',
  'safetyAvoidBefore2Title': 'Antes de 2 anos',
  'safetyAvoidBefore2Item1': 'Açúcar e alimentos ou bebidas adoçados',
  'safetyAvoidBefore2Item2':
      'Ultraprocessados: biscoito recheado, salgadinho, embutidos, refrigerante, achocolatado',
  'safetyAvoidChokingTitle': 'Risco de engasgo (pelo menos até os 4 anos)',
  'safetyAvoidChokingItem1':
      'Castanhas e amendoim inteiros ou em pedaços (até os 5 anos): só moídos ou em pasta fina',
  'safetyAvoidChokingItem2': 'Pipoca, milho em grão, bala dura, chiclete, marshmallow, bala de goma',
  'safetyAvoidChokingItem3': 'Uva, tomate-cereja e azeitona inteiros',
  'safetyAvoidChokingItem4': 'Salsicha em rodelas e pedaços grandes de queijo',
  'safetyAvoidChokingItem5': 'Cenoura, maçã e outros legumes ou frutas duros e crus em pedaços',
  'safetyAvoidNeverTitle': 'Nunca para bebês e crianças pequenas',
  'safetyAvoidNeverItem1':
      'Ovo cru ou com gema mole; carne, peixe e frutos do mar crus ou malpassados',
  'safetyAvoidNeverItem2': 'Leite e queijos não pasteurizados',
  'safetyAvoidNeverItem3':
      'Peixes com muito mercúrio: cação (tubarão), espadarte, marlim, cavala-rei, atum-patudo',
  'safetyAvoidNeverItem4': 'Bebida de arroz no lugar do leite',
  'safetyAllergensTitle': 'Alergênicos: como introduzir',
  'safetyAllergensIntro':
      'Ovo, amendoim, leite, trigo, soja, peixe, frutos do mar, castanhas e gergelim. Oferecer cedo, por volta dos 6 meses, ajuda a prevenir alergias; adiar não protege.',
  'safetyAllergensItem1': 'Um alergênico novo por vez, em casa, de manhã, com o bebê saudável',
  'safetyAllergensItem2': 'Comece com pouco (cerca de 1/4 de colher de chá), em textura segura',
  'safetyAllergensItem3':
      'Observe nas 2 horas seguintes e espere 2 a 3 dias antes do próximo alergênico novo',
  'safetyAllergensItem4': 'Se correu bem, continue oferecendo algumas vezes por semana',
  'safetyAllergensMildTitle': 'Sinais de reação',
  'safetyAllergensMildText':
      'Manchas vermelhas ou urticária, vermelhidão em volta da boca, inchaço nos lábios ou nos olhos, vômito, diarreia. Suspenda o alimento e fale com o pediatra.',
  'safetyAllergensEmergencyTitle': 'Emergência',
  'safetyAllergensEmergencyText':
      'Dificuldade para respirar, chiado, inchaço na língua ou na garganta, tosse que não para, voz rouca, palidez ou moleza: ligue 192 (SAMU) na hora.',
  'safetyAllergensDoctorFirst':
      'Fale com o pediatra antes se o bebê tem eczema grave, alergia alimentar já diagnosticada ou já teve uma reação.',
  'safetyDisclaimer': 'Conteúdo informativo. Não substitui a orientação do pediatra do seu bebê.',
  'safetyEmergencyLine': 'Em emergência, ligue 192 (SAMU).',
  'safetyGuideLink': 'Ver o guia de segurança',
  'foodSafetyTitle': 'Como oferecer com segurança',
  'chokingRiskHigh': 'Risco de engasgo: alto',
  'chokingRiskModerate': 'Risco de engasgo: médio',
  'foodSafetyFallbackHigh':
      'Alimento com risco de engasgo. Siga o formato indicado para a idade e nunca ofereça inteiro ou em rodelas.',
  'foodSafetyAlwaysLine': 'Sempre sentado, sempre com um adulto olhando.',
  'safetyCallEmergency': 'Ligar 192 (SAMU)',
  'fourYears': '4 anos',
  'otherFoods': 'Outros',
  'fromOneYear': 'A partir de 1 ano',

  // Guidance blocks (tips, recipes) and extra foods
  'sectionRoutine': 'Rotina e quantidades',
  'sectionDayToDay': 'Dia a dia',
  'infoExampleDay': 'Um dia de exemplo',
  'twoYears': '2 anos',
  'infoHowMuchTitle': 'Quanto oferecer: fome e saciedade',
  'infoHowMuchIntro':
      'Você decide o que, quando e onde o bebê come. Ele decide se come e quanto come.',
  'infoHowMuchItem1':
      'Quantidade de referência por almoço ou jantar, no total: 6 meses, 2 a 3 colheres de sopa; 7-8 meses, 3 a 4; 9-11 meses, 4 a 5; 1 a 2 anos, 5 a 6. É só um ponto de partida, não uma meta.',
  'infoHowMuchItem2':
      'Sinais de fome: inclina o corpo para a comida, abre a boca, aponta ou pega o alimento, fica animado ao ver a comida.',
  'infoHowMuchItem3':
      'Sinais de saciedade: vira o rosto, fecha a boca, empurra a comida ou a sua mão, come mais devagar, segura a comida na boca sem engolir, brinca com ela ou joga longe.',
  'infoHowMuchItem4':
      'Viu sinal de saciedade? Encerre a refeição. Não insista para raspar o prato.',
  'infoHowMuchItem5':
      'Nada de recompensa, chantagem ou distração (doce, brinquedo, tela) para fazer comer mais.',
  'infoHowMuchItem6':
      'Recusou a refeição? Não troque por lanche ou pelo alimento preferido: espere e ofereça de novo mais tarde ou na próxima refeição.',
  'infoHowMuchItem7':
      'O apetite muda de um dia para o outro. Depois de 1 ano o bebê cresce mais devagar e costuma comer menos: é esperado. Quem mostra se ele come o suficiente é a curva de crescimento na Caderneta da Criança.',
  'infoMilkDrinksTitle': 'Leite, água e outras bebidas',
  'infoMilkDrinksIntro':
      'Até 1 ano, o leite materno (ou a fórmula) continua sendo o principal alimento. A comida complementa, não substitui.',
  'infoMilkDrinksItem1':
      'Leite materno: em livre demanda, até 2 anos ou mais. Não é preciso trocar por leite de vaca nem por fórmula.',
  'infoMilkDrinksItem2':
      'Fórmula: prepare exatamente como o rótulo indica, sem diluir nem concentrar, no volume orientado pelo pediatra.',
  'infoMilkDrinksItem3':
      'Leite de vaca: antes de 1 ano, só como ingrediente (mingau, purê, bolo). Como bebida, a partir de 1 ano, integral e até cerca de 500 ml por dia; mais do que isso tira o apetite e favorece a anemia.',
  'infoMilkDrinksItem4':
      'Composto lácteo não é leite nem fórmula: tem açúcar e aditivos e não é indicado antes dos 2 anos. O rótulo é parecido com o da fórmula; procure as palavras \'composto lácteo\'.',
  'infoMilkDrinksItem5':
      'Água: a partir dos 6 meses, em copo aberto ou de transição, entre as refeições. Referência: cerca de 120 a 240 ml por dia dos 6 aos 12 meses e 1 a 4 copos por dia de 1 a 2 anos. Use água filtrada ou fervida.',
  'infoMilkDrinksItem6':
      'Suco: nenhum antes de 1 ano, nem natural. Depois, prefira a fruta inteira; se oferecer, no máximo 120 ml por dia, no copo, junto de uma refeição.',
  'infoMilkDrinksItem7':
      'Água de coco, chás e outras bebidas não substituem a água. Café, mate, chá preto, chá verde e refrigerante têm cafeína: nada disso até os 2 anos.',
  'infoRoutineTitle': 'Rotina de refeições por idade',
  'infoRoutineIntro':
      'Segundo o Guia Alimentar do Ministério da Saúde. Leite materno sempre que o bebê quiser; com fórmula, ela entra nos horários do leite.',
  'infoRoutineSub1Title': '6 meses',
  'infoRoutineSub1Item1':
      'Lanche da manhã: fruta. Almoço: o prato completo. Lanche da tarde: fruta.',
  'infoRoutineSub1Item2':
      'Até completar 7 meses, chegue a 3 refeições: almoço e 2 lanches, ou almoço, jantar e 1 lanche.',
  'infoRoutineSub1Item3':
      'Comida bem amassada com garfo (sem liquidificar nem peneirar) ou em palitos macios para pegar com a mão.',
  'infoRoutineSub1Day1': 'Acordar: leite materno',
  'infoRoutineSub1Day2': 'Lanche da manhã: manga em tiras',
  'infoRoutineSub1Day3': 'Almoço: arroz, feijão amassado, carne moída e abóbora',
  'infoRoutineSub1Day4': 'Lanche da tarde: banana',
  'infoRoutineSub1Day5': 'Noite: leite materno',
  'infoRoutineSub2Title': '7 e 8 meses',
  'infoRoutineSub2Item1': '4 refeições: almoço, jantar e 2 lanches com fruta, além do leite.',
  'infoRoutineSub2Item2':
      'Comida menos amassada ou bem picada e mais pedaços macios para comer sozinho.',
  'infoRoutineSub2Day1': 'Acordar: leite materno',
  'infoRoutineSub2Day2': 'Lanche da manhã: mamão em tiras',
  'infoRoutineSub2Day3': 'Almoço: arroz, feijão, frango desfiado e cenoura + pedaço de laranja',
  'infoRoutineSub2Day4': 'Lanche da tarde: pera madura em tiras',
  'infoRoutineSub2Day5': 'Jantar: polenta mole com carne e brócolis',
  'infoRoutineSub2Day6': 'Antes de dormir: leite materno',
  'infoRoutineSub3Title': '9 a 11 meses',
  'infoRoutineSub3Item1':
      'Mesmas 4 refeições. Comida picada na consistência da família; carnes desfiadas.',
  'infoRoutineSub3Item2':
      'Pedacinhos macios para treinar a pinça e colher própria para ele tentar sozinho.',
  'infoRoutineSub3Day1': 'Acordar: leite materno',
  'infoRoutineSub3Day2': 'Lanche da manhã: banana com aveia',
  'infoRoutineSub3Day3': 'Almoço: arroz, lentilha, picadinho de carne com legumes + mexerica',
  'infoRoutineSub3Day4': 'Lanche da tarde: melancia sem sementes em tiras',
  'infoRoutineSub3Day5': 'Jantar: macarrão com molho de tomate, frango e abobrinha',
  'infoRoutineSub3Day6': 'Antes de dormir: leite materno',
  'infoRoutineSub4Title': '1 a 2 anos',
  'infoRoutineSub4Item1':
      'Café da manhã, lanche da manhã, almoço, lanche da tarde e jantar, além do leite.',
  'infoRoutineSub4Item2':
      'No café e no lanche da tarde: fruta, ou cereal (pão caseiro, aveia, cuscuz de milho), ou raiz (aipim, batata-doce, inhame).',
  'infoRoutineSub4Item3':
      'Come a comida da família, em pedaços maiores. A porção dele sai da panela antes do sal.',
  'infoRoutineSub4Day1': 'Café da manhã: leite e cuscuz de milho com ovo',
  'infoRoutineSub4Day2': 'Lanche da manhã: goiaba',
  'infoRoutineSub4Day3': 'Almoço: arroz, feijão, carne de panela, couve refogada + laranja',
  'infoRoutineSub4Day4': 'Lanche da tarde: batata-doce cozida e leite',
  'infoRoutineSub4Day5': 'Jantar: galinhada com legumes',
  'infoRoutineSub4Day6': 'Antes de dormir: leite',
  'infoRoutineFooter':
      'Horários são flexíveis: o importante é ter rotina, com intervalos entre as refeições, sem beliscar.',
  'infoPlateTitle': 'Monte o prato do almoço e do jantar',
  'infoPlateIntro': 'A fórmula do Guia Alimentar, em toda refeição principal:',
  'infoPlateItem1':
      '1 cereal ou raiz: arroz, milho, macarrão, batata, mandioca, inhame, mandioquinha',
  'infoPlateItem2': '1 do grupo dos feijões: feijão, lentilha, grão-de-bico, ervilha seca',
  'infoPlateItem3': '1 ou mais legumes e verduras',
  'infoPlateItem4': '1 carne ou ovo: boi, frango, peixe, porco, fígado ou ovo bem cozido',
  'infoPlateItem5': 'Um pedaço pequeno de fruta junto da refeição ajuda a absorver o ferro',
  'infoPlateItem6':
      'Alimentos separados no prato, para o bebê conhecer cada sabor e cor; umedeça com o caldo do cozimento',
  'infoPlateItem7':
      'Tempere com alho, cebola, ervas e especiarias; nada de caldo pronto em cubo ou tempero industrializado',
  'infoIronSuppTitle': 'Ferro e vitaminas: o que vale saber',
  'infoIronSuppIntro':
      'Por volta dos 6 meses as reservas de ferro do bebê acabam, e a anemia é comum no Brasil nessa fase.',
  'infoIronSuppItem1':
      'Ofereça uma fonte de ferro em todo almoço e jantar: carne vermelha, coxa de frango, peixe, ovo, feijão, lentilha, grão-de-bico.',
  'infoIronSuppItem2':
      'Fígado é campeão de ferro, mas tem muita vitamina A: pouca quantidade, 1 a 2 vezes por semana.',
  'infoIronSuppItem3':
      'Junte vitamina C na mesma refeição: laranja, acerola, goiaba, mexerica, tomate.',
  'infoIronSuppItem4':
      'Leite de vaca em excesso, café, mate, chá preto e refrigerante de cola atrapalham a absorção de ferro.',
  'infoIronSuppItem5':
      'Suplemento de ferro: a Sociedade Brasileira de Pediatria e o Ministério da Saúde recomendam ferro em gotas para os bebês, em geral dos 6 aos 24 meses (antes, a partir dos 3 meses, se houver fator de risco; prematuros, mais cedo). A dose é do pediatra.',
  'infoIronSuppItem6':
      'Vitamina D: a SBP e a Academia Americana de Pediatria recomendam 400 UI por dia no primeiro ano (600 UI no segundo, pela SBP). Confirme com o pediatra.',
  'infoIronSuppItem7':
      'Ferro em gotas pode escurecer o cocô e manchar os dentes: dê com um pouco de água e limpe a boca depois.',
  'infoIronSuppFooter': 'Nunca dê suplemento sem a orientação do pediatra.',
  'infoPoopTitle': 'Cocô e intestino preso',
  'infoPoopIntro': 'Quando a comida entra, o cocô muda. Quase sempre é normal.',
  'infoPoopItem1':
      'Normal: fezes mais firmes e com cheiro mais forte, de cor variada pela comida (laranja da cenoura, vermelho da beterraba, verde das folhas) e com pedaços inteiros de feijão, milho ou casca de tomate.',
  'infoPoopItem2':
      'Esforço, careta e rosto vermelho para fazer cocô são comuns e não significam intestino preso, se o cocô sai macio.',
  'infoPoopItem3':
      'Intestino preso: cocô duro, em bolinhas, que dói para sair, ou muito menos vezes que o normal do seu bebê.',
  'infoPoopItem4':
      'O que ajuda: água em copo várias vezes ao dia, entre as refeições; frutas como mamão, ameixa, pera, laranja com bagaço e kiwi; feijão, legumes, verduras e aveia.',
  'infoPoopItem5':
      'Prefira a fruta inteira ao suco: o suco coado perde a fibra que solta o intestino.',
  'infoPoopItem6':
      'Procure o pediatra se houver sangue no cocô, choro intenso, barriga muito estufada, vômito, mais de 10 minutos de esforço sem conseguir, ou se não melhorar com a alimentação.',
  'infoStorageTitle': 'Guardar, congelar e esquentar',
  'infoStorageIntro':
      'Cozinhar uma vez e guardar porções economiza tempo, desde que com estes cuidados:',
  'infoStorageItem1':
      'Não deixe a comida esfriando em cima do fogão: guarde na geladeira em até 1 a 2 horas, em potes tampados.',
  'infoStorageItem2': 'Geladeira: use em até 2 dias. Peixe cozido e arroz, em até 1 dia.',
  'infoStorageItem3':
      'Congelador da geladeira de uma porta: até 10 dias. Freezer: até 30 dias. Congele em forminhas de gelo ou potinhos com a data.',
  'infoStorageItem4':
      'Descongele na geladeira ou na função descongelar do micro-ondas, nunca na pia. Use em até 24 horas e nunca congele de novo.',
  'infoStorageItem5':
      'Esquente até sair vapor por igual, mexa bem (o micro-ondas deixa pontos muito quentes), espere amornar e teste a temperatura. Reaqueça só uma vez.',
  'infoStorageItem6':
      'O que sobrou no prato do bebê vai para o lixo, mesmo que ele não tenha tocado: não guarde para a próxima refeição.',
  'infoStorageItem7':
      'Leite materno ordenhado: até 12 horas na prateleira de cima da geladeira (nunca na porta) e até 15 dias no congelador ou freezer.',
  'infoLabelsTitle': 'Rótulos: o que parece de bebê e não é',
  'infoLabelsIntro':
      'Até os 2 anos, nada de açúcar nem ultraprocessados. Muitos produtos vendidos para crianças são exatamente isso.',
  'infoLabelsItem1':
      'Leia a lista de ingredientes: 5 ou mais ingredientes, com nomes que você não usa em casa, indicam um ultraprocessado.',
  'infoLabelsItem2':
      'O açúcar se esconde com outros nomes: maltodextrina, dextrose, xarope de milho, xarope de malte, açúcar invertido.',
  'infoLabelsItem3':
      'Adoçante também não: aspartame, sucralose, ciclamato, acessulfame, estévia, xilitol e sorbitol não são indicados para crianças.',
  'infoLabelsItem4':
      'Parece leite, mas não é: iogurte com sabor, petit suisse, bebida láctea, achocolatado, leite fermentado e composto lácteo.',
  'infoLabelsItem5':
      'Biscoitos (maisena, água e sal, cream cracker, recheados), farinhas instantâneas com açúcar para mingau, gelatina, suco de caixinha, salgadinho, nugget, salsicha e macarrão instantâneo ficam fora até os 2 anos.',
  'infoLabelsItem6':
      'Papinha pronta não é necessária: a comida de casa, amassada ou em pedaços, é mais nutritiva e ensina o sabor real dos alimentos.',
  'infoRoutineChangesTitle': 'Creche, passeios e dias de doença',
  'infoRoutineChangesSub1Title': 'Creche e cuidadores',
  'infoRoutineChangesSub1Item1':
      'Conte à equipe o que o bebê já come, como ele come (BLW, colher ou os dois) e as alergias. Em caso de alergia, leve relatório médico.',
  'infoRoutineChangesSub1Item2':
      'Peça o cardápio: é direito da família. Biscoitos, achocolatados e outras bebidas adoçadas não deveriam estar nele.',
  'infoRoutineChangesSub1Item3':
      'Na volta para casa, não precisa repetir a refeição: veja o que ele aceitou, a que horas comeu e o apetite.',
  'infoRoutineChangesSub2Title': 'Passeios, festas e restaurante',
  'infoRoutineChangesSub2Item1':
      'Leve de casa uma fruta ou um lanche que ele goste: evita doces, balas e salgadinhos.',
  'infoRoutineChangesSub2Item2':
      'No restaurante, escolha pratos simples (arroz, feijão, legumes, carne grelhada), peça sem sal quando possível e corte no formato da idade.',
  'infoRoutineChangesSub2Item3':
      'Mesmo fora de casa: bebê sentado, um adulto olhando, nunca comendo no carro ou no carrinho.',
  'infoRoutineChangesSub3Title': 'Quando o bebê está doente',
  'infoRoutineChangesSub3Item1':
      'É normal comer menos. Ofereça o peito mais vezes e porções pequenas com mais frequência, na textura que ele preferir.',
  'infoRoutineChangesSub3Item2':
      'Com febre, vômito ou diarreia, ofereça mais água entre as refeições. Não é preciso tirar nenhum alimento natural do cardápio.',
  'infoRoutineChangesSub3Item3':
      'Na recuperação o apetite volta, às vezes maior: aumente as porções.',
  'infoRoutineChangesSub3Item4':
      'Procure atendimento se ele recusar líquidos, fizer pouco xixi, estiver muito molinho ou com dificuldade para respirar.',
  'food_acerola': 'Acerola',
  'prep_acerola':
      'Retire os caroços e ofereça só a polpa, amassada ou misturada em iogurte natural, mingau ou outra fruta amassada. Nunca inteira: é pequena, redonda e tem caroço. Ótima para servir junto do almoço, porque a vitamina C ajuda a absorver o ferro.',
  'safety_acerola': 'Acerola inteira é como uva e ainda tem caroço: alto risco de engasgo.',
  'food_acai': 'Açaí (polpa pura)',
  'prep_acai':
      'Use polpa pura, sem açúcar e pasteurizada, misturada em iogurte natural, mingau ou banana amassada. O açaí na tigela de lanchonete leva xarope de guaraná, açúcar, granola e leite condensado: não é para o bebê.',
  'safety_acai':
      'Compre polpa pasteurizada ou branqueada, de origem confiável: açaí mal processado já transmitiu doença de Chagas. O fruto inteiro tem caroço: nunca ofereça.',
  'food_pescada': 'Pescada / Merluza',
  'prep_pescada':
      'Cozinhe no vapor, assada ou ensopada até ficar opaca e desfiar fácil. 6 a 9 meses: lascas grandes ou amassada com caldo. A partir dos 9 meses: lascas pequenas. Confira cada lasca com os dedos para tirar as espinhas.',
  'safety_pescada': 'Espinhas finas: confira cada lasca antes de servir.',
  'allergen_pescada':
      'Peixe é um alergênico comum. Na primeira vez, ofereça sozinho e em pouca quantidade e observe nas 2 horas seguintes. Pescada e merluza têm pouco mercúrio e podem entrar cerca de 2 vezes por semana.',
  'food_alface': 'Alface e folhas cruas',
  'prep_alface':
      '6 a 9 meses: ofereça o talo grande da folha para o bebê morder, ou folha cozida picada bem fininha misturada na comida. A partir dos 9 meses: salada picada bem fininha, com azeite, e água no copo por perto. Higienize bem as folhas antes.',
  'safety_alface':
      'Pedacinhos de folha crua grudam no céu da boca e podem ser aspirados: pique bem fino ou ofereça o talo grande.',
  'food_ervas_frescas': 'Ervas frescas (salsinha, cebolinha, coentro, manjericão)',
  'prep_ervas_frescas':
      'Pique bem fino e misture na comida pronta, ou cozinhe junto. Ervas, alho e cebola são o jeito de dar sabor sem sal.',
  'safety_ervas_frescas': 'Use sempre picadas, nunca ramos inteiros.',
  'food_suco_fruta': 'Suco de fruta',
  'prep_suco_fruta':
      'Antes de 1 ano, não ofereça, nem natural: dê a fruta. Depois de 1 ano, prefira a fruta inteira; se der suco, natural, sem açúcar, no copo e junto de uma refeição, no máximo 120 ml por dia. Suco de caixinha, néctar e refresco em pó, nunca até os 2 anos.',
  'safety_suco_fruta':
      'Suco tem o açúcar da fruta sem a fibra: favorece cárie e tira o apetite para a comida.',
  'food_iogurte_com_sabor': 'Iogurte com sabor, petit suisse e bebida láctea',
  'prep_iogurte_com_sabor':
      'Até os 2 anos, troque por iogurte natural integral sem açúcar com fruta amassada. Estes produtos têm açúcar, corantes e aromatizantes, mesmo os vendidos como \'infantis\'.',
  'safety_iogurte_com_sabor':
      'Ultraprocessado com açúcar: o Guia Alimentar recomenda evitar até os 2 anos.',
  'allergen_iogurte_com_sabor': 'Derivado do leite de vaca (alergênico).',
  'food_biscoito_industrializado': 'Biscoitos de pacote (maisena, água e sal, rosquinha)',
  'prep_biscoito_industrializado':
      'Até os 2 anos, prefira lanches de verdade: fruta, pão caseiro, cuscuz de milho, batata-doce ou aipim. Biscoito de pacote tem açúcar, sal, gordura e aditivos, inclusive o de maisena e o de água e sal.',
  'safety_biscoito_industrializado':
      'Biscoito duro esfarela em pedaços secos e cortantes: é risco de engasgo para bebês.',
  'allergen_biscoito_industrializado':
      'Contém trigo (glúten) e muitas vezes leite, ovo ou soja: leia o rótulo.',
  'food_pao_de_queijo': 'Pão de queijo',
  'prep_pao_de_queijo':
      'O pronto para assar (congelado de mercado) é ultraprocessado: o Ministério da Saúde orienta não oferecer antes dos 2 anos. O caseiro, com pouco sal, pode entrar depois de 1 ano, de vez em quando: morno e não quente, partido em tiras finas, um pedaço por vez, com água no copo por perto.',
  'safety_pao_de_queijo':
      'Massa elástica e grudenta pode embolar na boca: tiras finas, um pedaço por vez, bebê sentado.',
  'allergen_pao_de_queijo': 'Contém leite (queijo) e ovo.',
  'food_cafe_cha': 'Café, mate e chás',
  'prep_cafe_cha':
      'Café, mate, chimarrão, chá preto e chá verde têm cafeína e atrapalham a absorção de ferro e cálcio: nada até os 2 anos, nem \'só um pouquinho\' no café com leite. Chás de ervas (camomila, erva-cidreira, hortelã) podem a partir dos 6 meses, sem açúcar e sem mel, desde que não substituam água, leite ou refeição.',
  'safety_cafe_cha':
      'Café com leite não é bebida de criança: o Guia Alimentar não recomenda antes dos 2 anos.',
  // One-tap feature poll + "Sugerir uma ideia" (card #375, 08/12/2026)
  'feature_poll.title': 'O que você quer ver primeiro?',
  'feature_poll.subtitle': 'Um toque responde. Quem usa decide o que vem depois.',
  'feature_poll.other': 'Outra coisa…',
  'feature_poll.close': 'Fechar',
  'feature_poll.thanks_title': 'Recebido, obrigado!',
  'feature_poll.thanks_body': 'Sua resposta entra na conta da próxima versão.',
  'suggest_idea.row': 'Sugerir uma ideia',
  'suggest_idea.title': 'Ajude a decidir o que vem por aí',
  'suggest_idea.subtitle': 'A gente lê cada sugestão. As melhores entram nas próximas versões.',
  'suggest_idea.placeholder': 'Conte o que faria diferença no seu dia a dia',
  'suggest_idea.send': 'Enviar ideia',
  'suggest_idea.cancel': 'Cancelar',
  'suggest_idea.success_body': 'Sua ideia já está na lista. Se ela entrar numa versão, você fica sabendo aqui no app.',
  'suggest_idea.error': 'Não deu pra enviar agora. Seu texto continua aqui.',
  'feature_poll.more': 'Mais',
  'feature_poll.option.weekly_menu': 'Cardápio da semana por idade',
  'feature_poll.option.allergies': 'Alergias',
  'feature_poll.option.more_recipes': 'Mais receitas',
};

// English translations
const Map<String, String> _enTranslations = {
  // ===== Foods expansion to 120 (2026-08) =====
  'food_nectarina': 'Nectarine',
  'prep_nectarina': 'Very ripe and soft, pitted, in thick slices. If it is firm, steam it until soft. From 9 months, small soft pieces.',
  'food_figo': 'Fig',
  'prep_figo': 'Ripe and soft, washed, halved or quartered so baby can eat the flesh. Dried figs only rehydrated and finely chopped.',
  'food_lichia': 'Lychee',
  'prep_lichia': 'Only very ripe fruit, peeled and pitted, finely chopped or quartered and flattened. Offer it with a meal, never on an empty stomach. Whole only after age 2.',
  'food_graviola': 'Soursop',
  'prep_graviola': 'Very ripe flesh with every seed removed, mashed or mixed into porridge. Strain out tough fibers. Never the seeds: they are toxic.',
  'food_nabo': 'Turnip',
  'prep_nabo': 'Cooked until very soft, in thick sticks or mashed. It turns mild and slightly sweet. Not raw.',
  'food_rabanete': 'Radish',
  'prep_rabanete': 'Always cooked until very soft (raw is hard and peppery): 6 to 9 months in large halves or mashed; later, thin cooked slices. Raw only finely grated after 12 months.',
  'food_acelga': 'Chard',
  'prep_acelga': 'Leaves cooked or sautéed and finely chopped, mixed into mashes or rice. The stems need longer cooking until soft; serve them in strips.',
  'food_aspargo': 'Asparagus',
  'prep_aspargo': 'Thick spears cooked whole until very soft, woody base removed, for baby to hold. From 9 months, small soft pieces. Not raw or firm.',
  'food_funcho': 'Fennel',
  'prep_funcho': 'Bulb roasted or steamed until very soft, in thick slices or chopped into food. Raw only as very thin slices after 12 months. Mild anise flavor.',
  'food_ervilha_torta': 'Snap Peas',
  'prep_ervilha_torta': 'Remove the string and cook until very soft. 6 to 9 months: whole pod, lightly flattened, to hold. From 9 months, small pieces with the inner peas flattened. Not raw.',
  'food_ovo_codorna': 'Quail Egg',
  'prep_ovo_codorna': 'Cook thoroughly and quarter. Never whole — the round shape is a choking hazard.',
  'allergen_ovo_codorna': 'Contains egg, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_carne_moida': 'Ground Beef',
  'prep_carne_moida': 'Shape into soft oblong meatballs, fully cooked, or serve loose and moist mixed into mashes. Iron-rich.',
  'food_castanha_para': 'Brazil Nut',
  'prep_castanha_para': 'Only after 1 year because of selenium: a single nut can exceed a baby\'s daily limit. Serve finely grated or as a smooth thinned paste, at most half a nut per day, a few times a week.',
  'allergen_castanha_para': 'Contains tree nut, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Introduce each type of nut separately.',
  'food_pistache': 'Pistachio',
  'prep_pistache': 'As thinned paste or ground into meal over food. Whole only after age 4.',
  'allergen_pistache': 'Contains tree nut, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Introduce each type of nut separately.',
  'food_macadamia': 'Macadamia',
  'prep_macadamia': 'As thinned paste or grated over food. Very hard — whole only after age 4.',
  'allergen_macadamia': 'Contains tree nut, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Introduce each type of nut separately.',
  'food_painco': 'Millet',
  'prep_painco': 'Cook as a creamy porridge or pressed patties. Gluten-free and easy to digest.',
  'food_trigo_sarraceno': 'Buckwheat',
  'prep_trigo_sarraceno': 'Despite the name, it is gluten-free. Cook well as porridge or use the flour in pancakes.',
  'food_pao_sirio': 'Pita Bread',
  'prep_pao_sirio': 'In strips, lightly warmed or toasted, plain or with a moist spread (hummus, tahini). Choose low-salt versions. Contains gluten.',
  'allergen_pao_sirio': 'Contains wheat (gluten), a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Celiac disease in the family: check with your pediatrician.',
  'food_iogurte_grego': 'Plain Greek Yogurt',
  'prep_iogurte_grego': 'Plain whole-milk, unsweetened. Thicker texture — great on a pre-loaded spoon.',
  'allergen_iogurte_grego': 'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_queijo_fresco': 'Fresh White Cheese',
  'prep_queijo_fresco': 'Only pasteurized fresh white cheese from a licensed producer; raw-milk artisanal cheese can carry listeria and brucella. Serve in thin slices, mashed or melted, and choose low-salt versions.',
  'allergen_queijo_fresco': 'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  // ===== Foods expansion to 100 (2026-08) =====
  'food_uva': 'Grape',
  'prep_uva': 'ALWAYS cut into quarters lengthwise and, for babies under 9 months, flatten each piece. Prefer seedless grapes. Whole or halved grapes are a serious choking hazard until age 4.',
  'food_pessego': 'Peach',
  'prep_pessego': 'Very ripe and soft, pitted, in thick slices with or without the skin. If it is firm, steam it until soft. From 9 months, small soft pieces.',
  'food_ameixa': 'Plum',
  'prep_ameixa': 'Very ripe and soft, pitted, in halves or thick slices; the skin helps baby grip. If it is firm, cook it until soft. From 9 months, small soft pieces.',
  'food_abacaxi': 'Pineapple',
  'prep_abacaxi': 'Very ripe, peeled and cored, in long flat strips. From 9 months, small soft pieces. Never firm cubes or canned chunks. It is acidic: mild redness around the mouth is common.',
  'food_coco': 'Coconut',
  'prep_coco': 'Up to 9 months: only finely shredded unsweetened coconut mixed into porridge or fruit, or coconut milk in food. From 9 months: thin soft strips. Chunks, flakes and chips only after 18 months.',
  'food_mirtilo': 'Blueberry',
  'prep_mirtilo': '6 to 9 months: mashed, or cooked until they burst, mixed into plain yogurt or porridge. From 9 months: flatten each one between your fingers. Whole only once the child chews well, always supervised.',
  'food_framboesa': 'Raspberry',
  'prep_framboesa': 'Very ripe and soft: flatten each one between your fingers or tear it in half before serving, or mash it into porridge. Wash well. From 12 months, whole if the child chews well.',
  'food_amora': 'Blackberry',
  'prep_amora': 'Only very ripe and soft. Up to 9 months: mashed or flattened between your fingers. From 9 months: quartered lengthwise or flattened. Never serve firm or large berries whole.',
  'food_cereja': 'Cherry',
  'prep_cereja': 'Always pitted and quartered (or flattened). Up to 9 months it can also be mashed into plain yogurt or porridge. Never whole or just halved: same shape and risk as grapes.',
  'food_tangerina': 'Tangerine',
  'prep_tangerina': 'Remove the seeds and the membrane of each segment. Up to 9 months: mashed flesh or flattened pieces. From 9 months: small pieces of flesh. Whole segments with membrane only after 18 months.',
  'food_goiaba': 'Guava',
  'prep_goiaba': 'Very ripe and soft: remove the skin and all the seeds (scoop the flesh with a spoon) and serve it mashed or in large soft pieces. Never with seeds.',
  'food_caqui': 'Persimmon',
  'prep_caqui': 'Only very ripe and soft: flesh scooped with a spoon or soft wedges, seeds and calyx removed. From 9 months, small pieces. Firm persimmon is slippery and astringent: wait until it ripens.',
  'food_damasco': 'Apricot',
  'prep_damasco': 'Fresh: very ripe, pitted, in halves or mashed. Dried: soak in hot water and chop very finely, mixed into food. Whole dried apricots only after age 2.',
  'food_banana_da_terra': 'Plantain',
  'prep_banana_da_terra': 'Always cooked, baked or grilled until very soft, in thick sticks or mashed. Raw plantain is hard and hard to digest. No sugar, not fried.',
  'food_maracuja': 'Passion fruit',
  'prep_maracuja': 'Only the pulp of fully ripe fruit (wrinkled skin), mixed into plain yogurt or mashed fruit, without sugar. The seeds are not usually a choking hazard; strain them if you prefer.',
  'food_batata': 'Potato',
  'prep_batata': 'Cooked until very soft, in thick sticks or mashed with a drizzle of olive oil. No added salt. No fries or chips.',
  'food_espinafre': 'Spinach',
  'prep_espinafre': 'Cooked or sautéed and finely chopped, mixed into mashes, rice, omelets or patties. Loose leaves can stick to the roof of the mouth and cause gagging, which is normal.',
  'food_couve': 'Kale',
  'prep_couve': 'Stem removed, sautéed and very finely chopped, mixed into beans, rice or mashes. Raw leaves or large strips are hard to chew.',
  'food_ervilha': 'Peas',
  'prep_ervilha': 'Well cooked and flattened one by one, or mashed. From 9 months, once baby uses a pincer grasp, lightly flattened is fine. Firm whole peas are small and slippery.',
  'food_milho': 'Corn',
  'prep_milho': '6 to 12 months: cooked corn on the cob cut into thick rounds, bigger than baby\'s mouth, to gnaw. Loose kernels only after 12 months, mashed or mixed in. Popcorn only after age 4.',
  'food_pimentao': 'Bell pepper',
  'prep_pimentao': 'Roasted or steamed until very soft, skin and seeds removed, in wide strips. Raw only as very thin strips after 12 months.',
  'food_berinjela': 'Eggplant',
  'prep_berinjela': 'Roasted or sautéed in thick strips until very soft, skin on to help grip. From 9 months, small soft pieces.',
  'food_quiabo': 'Okra',
  'prep_quiabo': 'Cooked whole until soft and halved lengthwise, or chopped into dishes. Never firm rounds. Roasting at high heat reduces the slime.',
  'food_repolho': 'Cabbage',
  'prep_repolho': 'Cooked until very soft and finely chopped, mixed into other dishes. Raw cabbage is hard to chew.',
  'food_cebola': 'Onion',
  'prep_cebola': 'Always well cooked or sautéed and finely chopped, as seasoning in family food. Adds flavor without salt. No raw rings or chunks.',
  'food_alho': 'Garlic',
  'prep_alho': 'Only cooked or roasted, grated, finely minced or mashed, as seasoning in family food from 6 months. Never a whole raw clove. Helps baby get used to the family\'s flavors.',
  'food_cogumelo': 'Mushroom',
  'prep_cogumelo': 'Always well cooked, never raw. 6 to 9 months: large mushrooms in thick slices to hold, or finely chopped into food. Later, small pieces. Only store-bought mushrooms, never foraged.',
  'food_mandioca': 'Cassava',
  'prep_mandioca': 'Use only sweet cassava sold for cooking, peeled and cooked until very soft. Remove the central fiber and serve it in thick sticks or mashed. Never raw.',
  'food_couve_bruxelas': 'Brussels sprouts',
  'prep_couve_bruxelas': 'Cooked until very soft (squashes between your fingers), quartered or halved and lightly flattened. Roasting with olive oil makes it tastier. Not raw or firm.',
  'food_mandioquinha': 'Arracacha',
  'prep_mandioquinha': 'Cooked until very soft, in thick sticks or a creamy mash. Light and easy to digest, a great first food.',
  'food_carne_suina': 'Pork',
  'prep_carne_suina': 'Cook until shreddable with no pink inside (loin or shoulder) and serve in large soft strips or shredded. Rich in iron and zinc. Avoid ham, bacon, sausages and other processed meats.',
  'food_peru': 'Turkey',
  'prep_peru': 'Serve shredded or in soft strips from the thigh, which is juicier. Avoid deli turkey products.',
  'food_cordeiro': 'Lamb',
  'prep_cordeiro': 'Slow-cook until very tender, in strips or shredded. One of the most iron-rich meats.',
  'food_figado': 'Liver',
  'prep_figado': 'Extremely iron-rich. Offer small amounts once a week, well cooked and mashed.',
  'food_tilapia': 'Tilapia',
  'prep_tilapia': 'Mild white fish, ideal to start. Cook well, flake and double-check for bones.',
  'allergen_tilapia': 'Contains fish, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_salmao': 'Salmon',
  'prep_salmao': 'Rich in brain-building omega-3. Bake or poach, flake into large pieces and remove all bones.',
  'allergen_salmao': 'Contains fish, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_sardinha': 'Sardine',
  'prep_sardinha': 'Fresh or canned (in water, no salt), mashed with soft bones removed. Packed with omega-3 and calcium.',
  'allergen_sardinha': 'Contains fish, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_atum': 'Tuna',
  'prep_atum': 'Use canned light (skipjack) tuna in water, no salt added, flaked and mixed into a mash or porridge. At most 1–2 times a week. Avoid albacore (white), bigeye and tuna steaks.',
  'allergen_atum': 'Contains fish, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_tofu': 'Tofu',
  'prep_tofu': 'Serve firm tofu in thick sticks, plain or lightly pan-seared. Good source of protein and calcium.',
  'allergen_tofu': 'Contains soy, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_edamame': 'Edamame',
  'prep_edamame': 'Cook well and flatten each bean before serving, or offer as a mash. Whole beans are a choking hazard.',
  'allergen_edamame': 'Contains soy, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_amendoim': 'Peanut',
  'prep_amendoim': 'Only as 100% peanut butter, thinly spread or thinned into porridge. Never whole or in pieces before age 4.',
  'allergen_amendoim': 'Top allergen. Introducing it early (around 6 months) and keeping it 2–3 times a week lowers allergy risk. Start with 1/4 teaspoon of thinned peanut butter and watch for 2 hours. Severe eczema or egg allergy: talk to your pediatrician FIRST — testing and introduction at 4–6 months may be advised.',
  'food_castanha_caju': 'Cashew',
  'prep_castanha_caju': 'Only as thinned nut butter or ground meal sprinkled on food. Whole cashews are off-limits before age 4.',
  'allergen_castanha_caju': 'Contains tree nut, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Introduce each type of nut separately.',
  'food_amendoa': 'Almond',
  'prep_amendoa': 'As thinned almond butter or almond flour in recipes. Never whole or slivered before age 4.',
  'allergen_amendoa': 'Contains tree nut, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Introduce each type of nut separately.',
  'food_nozes': 'Walnut',
  'prep_nozes': 'As thin nut butter or ground into meal and mixed into food. Whole only after age 4.',
  'allergen_nozes': 'Contains tree nut, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Introduce each type of nut separately.',
  'food_gergelim': 'Sesame (Tahini)',
  'prep_gergelim': 'Serve as tahini thinly spread on bread or thinned into porridge and mashes.',
  'allergen_gergelim': 'Contains sesame, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_arroz_integral': 'Brown Rice',
  'prep_arroz_integral': 'Cook until very soft, almost porridge-like, and serve as pressed balls. It has more arsenic than white rice: cook in plenty of water, drain the excess and rotate with other grains.',
  'food_polenta': 'Polenta',
  'prep_polenta': 'Serve creamy on a spoon or set firm and cut into grilled sticks. Skip salty cheese in the recipe.',
  'food_cuscuz': 'Couscous (corn or wheat)',
  'prep_cuscuz': 'Brazilian corn couscous (cuscuz) is gluten-free; Moroccan couscous is wheat. Serve well hydrated and moist, on a spoon or as pressed balls, with no salt or salted butter.',
  'allergen_cuscuz': 'Only Moroccan (wheat) couscous is an allergen and contains gluten; corn couscous does not. Wheat: offer from 6 months, a small amount, one new food at a time, and watch for 2 hours. Celiac disease in the family or a known allergy: talk to your pediatrician first.',
  'food_tapioca': 'Tapioca',
  'prep_tapioca': 'No official source sets an age for tapioca: the general rule for starting solids applies, from 6 months (WHO, Brazil\'s Ministry of Health). The dough is chewy and sticky, and sticky foods are among the most common choking hazards (CDC): make it thin and soft with a moist filling (mashed banana, cheese). 6 to 9 months: wide strips; from 9 months, small pieces. Too dry it can clump in the mouth.',
  'food_cevada': 'Barley',
  'prep_cevada': 'Cook until very soft, in soups and stews. Contains gluten.',
  'allergen_cevada': 'Barley contains gluten. It can start from 6 months, in a small amount at first, one new food at a time; watch for 2 hours. Celiac disease in the family, severe eczema or a known allergy: talk to your pediatrician first.',
  'food_bulgur': 'Bulgur Wheat',
  'prep_bulgur': 'Cook well until soft and moist. Great in veggie patties. Contains gluten.',
  'allergen_bulgur': 'Contains wheat (gluten), a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Celiac disease in the family: check with your pediatrician.',
  'food_centeio': 'Rye Bread',
  'prep_centeio': 'Serve in lightly toasted strips. Very fresh crumb can ball up — toast it first. Contains gluten.',
  'allergen_centeio': 'Rye contains gluten. It can start from 6 months, in a small amount at first, one new food at a time; watch for 2 hours. Celiac disease in the family, severe eczema or a known allergy: talk to your pediatrician first.',
  'food_chia': 'Chia Seeds',
  'prep_chia': 'Always hydrated (soak 15 min) in porridge, yogurt or pudding. Dry seeds can irritate the throat.',
  'food_linhaca': 'Flaxseed',
  'prep_linhaca': 'Use ground, sprinkled over porridge and fruit. Whole seeds pass through undigested.',
  'food_pao_integral': 'Whole Wheat Bread',
  'prep_pao_integral': 'Lightly toasted strips are safer than fresh crumb. Choose bread with no sugar and little salt.',
  'allergen_pao_integral': 'Contains wheat (gluten), a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Celiac disease in the family: check with your pediatrician.',
  'food_queijo_cottage': 'Cottage Cheese',
  'prep_queijo_cottage': 'Choose lower-sodium versions and serve on a spoon or mixed with mashed fruit.',
  'allergen_queijo_cottage': 'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_ricota': 'Ricotta',
  'prep_ricota': 'Creamy and low in sodium. Serve on a spoon, spread on bread or mixed into vegetables.',
  'allergen_ricota': 'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_kefir': 'Kefir',
  'prep_kefir': 'Plain, unsweetened, made with pasteurized milk, on a spoon or mixed into fruit and porridge. Not a replacement for breast milk or formula as a drink before 1 year.',
  'allergen_kefir': 'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_manteiga': 'Butter',
  'prep_manteiga': 'Use unsalted, for cooking vegetables or thinly spread on bread. Good fat for energy.',
  'allergen_manteiga': 'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'food_cream_cheese': 'Cream Cheese',
  'prep_cream_cheese': 'Thinly spread on bread or as a creamy base with vegetables. Choose no-added-salt versions.',
  'allergen_cream_cheese': 'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  // App general
  'appTitle': 'Baby Food Introduction',
  'appSubtitle': 'Complete BLW guide for your baby',

  // Navigation
  'home': 'Home',
  'foods': 'Foods',
  'foodDiary': 'Food Diary',
  'diaryTab': 'Diary',
  'allergens': 'Allergens',
  'blwTips': 'BLW Tips',

  // Subtitles
  'foodsSubtitle': 'Discover what to offer at each stage',
  'diarySubtitle': 'Record introduced foods',
  'allergensSubtitle': 'Foods that need attention',
  'tipsSubtitle': 'Learn the best practices',
  'infoCardText':
      'Solid foods start around 6 months, while breastfeeding continues.',

  // Food categories
  'fruits': 'Fruits',
  'vegetables': 'Vegetables',
  'proteins': 'Proteins',
  'grains': 'Grains & Cereals',
  'dairy': 'Dairy',

  // Age groups
  'sixMonths': '6 months',
  'sevenMonths': '7 months',
  'eightMonths': '8 months',
  'nineMonths': '9 months',
  'tenToTwelveMonths': '10-12 months',
  'afterOneYear': 'After 1 year',
  'fromAge': 'From {age}',

  // Acceptance
  'loved': 'Loved it',
  'liked': 'Liked it',
  'neutral': 'Neutral',
  'disliked': 'Disliked',
  'refused': 'Refused',

  // Reactions
  'noReaction': 'No reaction',
  'mildReaction': 'Mild',
  'moderateReaction': 'Moderate',
  'severeReaction': 'Severe',

  // Food detail
  'category': 'Category',
  'babyAge': "Baby's age",
  'startTrialButton': 'Start Free Trial',
  'notIntroducedYet': 'Not introduced yet',
  'tryNext': 'Try next',
  'searchFoods': 'Search foods...',
  'howToPrepare': 'How to Prepare',
  'allergenWarning': 'Warning: Allergen',
  'allergenDefaultInfo':
      'This food can cause an allergic reaction. The first time, offer it on its own in a small amount and watch your baby for the next 2 hours. If it goes well, keep offering it regularly.',
  'addToDiary': 'Add to Diary',

  // Food log
  'noRecordsYet': 'No records yet',
  'startRecording':
      'Start recording the foods\nyour baby has tried!',
  'addRecord': 'Add Record',
  'today': 'Today',
  'yesterday': 'Yesterday',
  'deleteRecord': 'Delete record?',
  'deleteRecordConfirm': 'Do you want to delete the {food} record?',
  'cancel': 'Cancel',
  'delete': 'Delete',

  // Food log detail
  'details': 'Details',
  'edit': 'Edit',
  'acceptance': 'Acceptance',
  'reaction': 'Reaction',
  'deleteRecordButton': 'Delete Record',

  // Add food log
  'newRecord': 'New Record',
  'food': 'Food',
  'selectFood': 'Select a food',
  'date': 'Date',
  'howWasAcceptance': 'How was the acceptance?',
  'anyReaction': 'Any reaction?',
  'notes': 'Notes',
  'notesOptional': 'Notes (optional)',
  'notesHint': 'E.g.: Ate well at lunch, made a face at first...',
  'saveRecord': 'Save Record',
  'recordSaved': '{food} record saved!',

  // Allergens screen
  'allergenicFoods': 'Allergenic Foods',
  'whatAreAllergens': 'What are allergens?',
  'allergensExplanation':
      'Egg, peanut, milk, wheat, soy, fish, shellfish, tree nuts and sesame cause most food allergies. We now know that offering them early, around 6 months alongside other foods, helps prevent allergies; waiting does not protect. Introduce one at a time and, once it goes well, keep offering it a few times a week.\n\nSevere eczema, a diagnosed allergy or a past reaction? Talk to your pediatrician first.',
  'howToIntroduce': 'How to introduce',
  'step1': 'Offer one new allergen at a time, at home, in the morning or early afternoon and when baby is well, so you can watch',
  'step2': 'Start small (about 1/4 teaspoon), mixed into a food baby already eats well',
  'step3': 'Watch for the next 2 hours and wait 2 to 3 days before introducing another new allergen',
  'step4': 'Signs of a reaction: red patches or hives, swelling of the lips or eyes, vomiting, diarrhea. Stop the food and call your pediatrician',
  'step5': 'Trouble breathing, wheezing, swelling of the tongue or throat, nonstop coughing, paleness or floppiness: it\'s an emergency. Call emergency services right away',

  // Tips screen
  'whenToStart': 'When to start?',
  'whenToStartContent':
      'Start solids around 6 months (never before 4 months), while continuing breast milk or formula. Your baby is ready when all of these signs show up together:\n\n• Sits with little or no support and holds their head steady\n• Shows interest in food\n• Grabs objects and brings them to the mouth\n• No longer pushes food out with the tongue\n\nPremature baby, developmental delay or trouble swallowing? Plan the start with your pediatrician.',
  'whatIsBLW': 'What is BLW?',
  'whatIsBLWContent':
      'With BLW (Baby-Led Weaning), your baby feeds themselves with their hands from the start: you offer safe foods in the right shape for their age, and baby decides what and how much to eat.\n\nIt encourages independence, motor skills and appetite self-regulation.\n\nA trial with 206 babies (BLISS, 2016) found that, with safe shapes and supervision, babies did not choke more often than with spoon-feeding. BLW is not the only right way: you can combine both, letting your baby explore with their hands and also offering food on a spoon.',
  'howToCut': 'How to cut foods?',
  'howToCutContent':
      'Around 6 months (baby grabs with the whole hand):\n• Finger-length strips, so baby can hold one end and munch the other\n• Soft enough to squash between your thumb and index finger\n\nAround 9 months (pincer grasp):\n• Small, soft bite-size pieces, about the size of a chickpea\n\nAt any age:\n• Grapes, cherry tomatoes and other small round foods: always cut into quarters lengthwise\n• Blueberries and chickpeas: flattened\n• Hard vegetables: cooked until soft. Raw apple and carrot: grated only\n• Never in coins or rounds (sausage, carrot)',
  'chokingVsGag': 'Gagging vs. choking',
  'chokingVsGagContent':
      'GAGGING: normal and protective\n• It\'s loud: baby coughs, retches, eyes water, may turn red\n• Stay calm, stay close and let baby work it out\n• Don\'t put your finger in their mouth: it can push food further in\n\nCHOKING (blocked airway): emergency\n• It\'s silent: baby can\'t cry, cough or breathe properly\n• May make a high-pitched sound; lips, gums or nails turn bluish\n\nIf your baby (under 1) is choking:\n1. Shout for help and call emergency services\n2. Lay baby face down along your forearm, head lower than the chest, supporting the jaw\n3. Give up to 5 firm back blows between the shoulder blades with the heel of your hand\n4. Turn baby face up and give up to 5 chest thrusts with 2 fingers in the center of the chest, just below the nipple line\n5. Repeat until the food comes out or help arrives. If baby becomes unresponsive, start CPR\n\nTake an infant first-aid course before you start.',
  'forbiddenFoods': 'Foods to avoid',
  'forbiddenFoodsContent':
      'BEFORE 1 YEAR\n• Honey, even in baked goods (risk of botulism)\n• Cow\'s milk as a drink (fine in cooking, plain yogurt and cheese)\n• Added salt: set baby\'s portion aside before salting family food\n• Juice, even 100% fruit: offer the fruit instead\n\nBEFORE 2 YEARS\n• Added sugar and sweetened foods\n• Ultra-processed foods: cookies, chips, processed meats, soda\n\nCHOKING HAZARDS (until at least age 4)\n• Whole nuts and peanuts (until age 5): only ground or as a thin spread\n• Popcorn, hard candy, gum, marshmallows\n• Whole grapes and cherry tomatoes: cut into quarters lengthwise\n• Hot dog or sausage coins; raw carrot and apple chunks\n\nNEVER FOR BABIES\n• Raw or runny eggs; raw or undercooked meat, fish and shellfish\n• Unpasteurized milk and cheese\n• High-mercury fish: shark, swordfish, marlin, king mackerel, bigeye tuna, tilefish\n• Rice drinks instead of milk',
  'importantTips': 'Important tips',
  'importantTipsContent':
      '1. Offer the same food many times (10 to 15) before deciding your baby doesn\'t like it\n\n2. Don\'t force: respect hunger and fullness cues\n\n3. Eat with your baby: they learn by imitation\n\n4. Keep mealtimes calm and distraction-free\n\n5. Offer water in an open cup\n\n6. Until 1 year, breast milk or formula is still the main source of nutrition. Breastfeeding can continue to 2 years or beyond',
  'safety': 'Safe mealtimes',
  'safetyContent':
      '• Baby always sitting upright in a high chair, facing you\n• An adult watching the whole time: never leave baby eating alone\n• Never offer food in the car, stroller or car seat, or while baby is lying down or walking\n• No screens or games during meals\n• Baby brings food to the mouth at their own pace: never put pieces in baby\'s mouth\n• Check the temperature before offering\n• Take an infant first-aid course',
  'consultPediatrician':
      'Informational content based on guidance from the WHO, the American Academy of Pediatrics, the CDC and the NHS. It does not replace your pediatrician\'s advice: talk to them before you start and whenever you have questions.',
  'patience': 'Patience and Persistence',
  'patienceContent':
      'It\'s normal for babies to reject new foods.\n\n- Offer the same food 10-15 times\n- Change the preparation method\n- Take breaks of a few days\n- Don\'t force, respect baby\'s signals\n- Every baby has their own pace\n- Celebrate small wins\n\nPersistence with patience is key to a good relationship with food.',
  'familyMeals': 'Family Meals',
  'familyMealsContent':
      'Eating together makes a difference!\n\n• Babies learn by imitation\n• Include your baby in family meals\n• Offer the same food, setting baby\'s portion aside before adding salt\n• Avoid distractions like TV and phones\n• Keep the mood calm and positive\n• Make meals a time for connection\n\nBabies who eat with the family tend to accept foods better.',
  'varietyTip': 'Variety of Flavors',
  'varietyTipContent':
      'The more flavors, the better!\n\n• Offer different textures\n• Vary how you prepare foods\n• Season with natural flavors: garlic, onion, herbs and mild spices\n• Don\'t mask the taste of foods\n• Let baby explore\n• No added salt or sugar\n\nBabies exposed to variety early tend to be less picky later.',

  // Recipes
  'recipes': 'Recipes',
  'recipesSubtitle': 'Easy and nutritious recipes for your baby',
  'recipe': 'Recipe',
  'all': 'All',
  'breakfast': 'Breakfast',
  'lunch': 'Lunch',
  'dinner': 'Dinner',
  'snack': 'Snack',
  'allergen': 'Allergen',
  'ingredients': 'Ingredients',
  'instructions': 'Instructions',
  'tip': 'Tip',
  'recipeMinAge': '{months}+ months',
  'recipesSafetyNotice':
      'No salt, sugar or honey before age 1. Baby always seated and supervised. One new allergen at a time.',

  // No foods message
  'noFoodsAvailable': 'No foods available',
  'noFoodsForAge': 'for {age}',

  // Food names
  'food_banana': 'Banana',
  'food_abacate': 'Avocado',
  'food_manga': 'Mango',
  'food_pera': 'Pear',
  'food_mamao': 'Papaya',
  'food_melao': 'Cantaloupe',
  'food_melancia': 'Watermelon',
  'food_maca': 'Apple',
  'food_morango': 'Strawberry',
  'food_kiwi': 'Kiwi',
  'food_laranja': 'Orange',
  'food_batata_doce': 'Sweet Potato',
  'food_cenoura': 'Carrot',
  'food_abobora': 'Pumpkin',
  'food_chuchu': 'Chayote',
  'food_brocolis': 'Broccoli',
  'food_couve_flor': 'Cauliflower',
  'food_abobrinha': 'Zucchini',
  'food_vagem': 'Green Beans',
  'food_beterraba': 'Beet',
  'food_inhame': 'Taro',
  'food_tomate': 'Tomato',
  'food_pepino': 'Cucumber',
  'food_frango': 'Chicken',
  'food_carne_bovina': 'Beef',
  'food_gema_ovo': 'Egg Yolk',
  'food_peixe': 'Fish',
  'food_feijao': 'Beans',
  'food_lentilha': 'Lentils',
  'food_grao_de_bico': 'Chickpea',
  'food_ovo_inteiro': 'Whole Egg',
  'food_camarao': 'Shrimp',
  'food_arroz': 'Rice',
  'food_aveia': 'Oatmeal',
  'food_macarrao': 'Pasta',
  'food_pao': 'Bread',
  'food_quinoa': 'Quinoa',
  'food_iogurte_natural': 'Plain Yogurt',
  'food_queijo': 'Cheese',
  'food_leite_vaca': 'Cow\'s Milk',

  // Food preparations
  'prep_banana':
      'Ripe banana in a piece about the length of an adult finger, with some peel left at the bottom as a handle (baby does not eat the peel), or mashed. From 9 months, small soft pieces.',
  'prep_abacate':
      'Ripe avocado in thick slices or wedges; if it is too slippery, roll it in ground oats or leave a strip of skin on as a handle. It can also be mashed into porridge or onto toast.',
  'prep_manga':
      'Very ripe: in wide spears with the skin on as a handle, or the large peeled pit with a little flesh left on for baby to gnaw. From 9 months, small soft pieces. Never firm cubes.',
  'prep_pera':
      'Only very ripe and soft (squashes with light finger pressure), in thick peeled slices with the seeds removed. If it is firm, steam it or grate it finely.',
  'prep_mamao':
      'Very ripe papaya, skin and seeds removed, in thick slices or mashed. If it is slippery, roll it in ground oats. From 9 months, small soft pieces.',
  'prep_melao': 'Wash and scrub the rind before cutting. Serve very ripe, rind and seeds removed, in long flat slices (crescents). From 9 months, thin finger-size pieces.',
  'prep_melancia':
      'Remove all seeds. 6 to 9 months: thick sticks (two adult fingers wide), rind removed, for baby to hold and suck. From 9 months: small bite-size pieces. Never as melon balls.',
  'prep_maca':
      'Steamed until it squashes between your fingers, in halves or thick slices without seeds, or finely grated raw. Raw only as very thin slices after 12 months; raw chunks not until about age 2.',
  'prep_morango': '6 to 9 months: large, ripe, soft strawberries, whole with the leaves removed, or mashed. From 9 months: thin slices or quarters. Small or firm berries always quartered. Wash well.',
  'prep_kiwi': 'Very ripe and soft, peeled, in halves or thick lengthwise wedges. From 9 months: thin slices or small pieces; roll them in ground oats if slippery.',
  'prep_laranja':
      '6 to 9 months: thick wedges with the peel on and seeds removed, to hold and suck. From 9 months: small pieces of flesh with membrane, peel and seeds removed. Offer the fruit rather than juice.',
  'prep_batata_doce':
      'Steamed or roasted until very soft (squashes between your fingers), in thick finger-size sticks, skin on or off, or mashed. A source of vitamin A.',
  'prep_cenoura':
      'Cooked until it squashes between your fingers, in thick lengthwise sticks (two adult fingers wide), or mashed. Never raw sticks or coins. Finely grated raw only from 9 months, mixed into food.',
  'prep_abobora':
      'Steamed or roasted until very soft, seeds removed, in thick wedges with the skin on as a handle, or mashed. Naturally sweet and easy to eat.',
  'prep_chuchu':
      'Peeled, with the central seed removed, cooked until very soft, in thick sticks or mashed. Mild flavor, great for starting.',
  'prep_brocolis':
      'Large florets steamed until very soft, with the stem as a handle for baby to hold. From 9 months, small soft pieces. Not raw.',
  'prep_couve_flor':
      'Large florets steamed until very soft, with the stem as a handle. From 9 months, small soft pieces. Not raw.',
  'prep_abobrinha':
      'Steamed, roasted or grilled until very soft, in thick sticks with the skin on (helps grip). From 9 months, small soft pieces. Not raw.',
  'prep_vagem':
      'Trim the ends and string, then cook until very soft (squashes between your fingers). 6 to 9 months: whole beans to hold. From 9 months, small pieces. Never raw or crunchy.',
  'prep_beterraba':
      'Boiled or roasted until very soft, peeled, in thick sticks or wedges, or mashed. Never raw chunks. It can turn pee and poop reddish, which is normal.',
  'prep_inhame':
      'Always thoroughly cooked (raw taro irritates the mouth and throat), peeled, mashed or in soft sticks. Wear gloves to peel it if it makes your skin itch.',
  'prep_tomate':
      '6 to 9 months: a large ripe tomato in thick wedges to hold and suck. From 9 months: small pieces or thin slices. Cherry tomatoes, always quartered lengthwise.',
  'prep_pepino': '6 to 9 months: cucumber halved lengthwise, seeds scooped out, as a long piece for baby to gnaw. From 9 months: thin half-moon slices. Never chunks or thick rounds.',
  'prep_frango':
      'Cook until tender with no pink inside. 6–9 months: a large drumstick with skin and loose bones removed, or finely shredded mixed into something moist. 9+ months: small soft pieces. No salt.',
  'prep_carne_bovina':
      'Cook until it falls apart (pressure cooker or slow-cook). 6–9 months: large strips about two fingers wide to suck on, or shredded/ground mixed into a mash. 9+ months: small soft pieces. No salt.',
  'prep_gema_ovo':
      'Current guidance is to offer the whole egg (yolk and white), fully cooked, from 6 months. Firm yolk mashed with breast milk, or a well-cooked omelet in strips. Never runny, undercooked or raw.',
  'prep_peixe':
      'Choose low-mercury fish: tilapia, salmon, sardines, hake, cod, trout. Cook well, flake and check for bones. Never shark, swordfish, marlin, king mackerel or bigeye tuna.',
  'prep_feijao':
      'Cook well and serve the mashed beans, not just the broth (the broth has few nutrients). 9+ months: soft beans flattened one by one with a fork. Season with onion, garlic and herbs, no salt.',
  'prep_lentilha': 'Cook until it falls apart and serve mashed, as a thick purée or in soft patties. Rich in iron: serve with a vitamin C-rich fruit to boost absorption.',
  'prep_grao_de_bico':
      'Up to 9 months: mashed or as unsalted hummus. 9–12 months: well cooked and flattened one by one with a fork. Whole only after 1 year, once chewing well, and supervised.',
  'prep_ovo_inteiro':
      'Can start at 6 months, always fully cooked: a well-cooked omelet in strips, or hard-boiled egg in quarters or mashed. Yolk and white firm, never runny. Once tolerated, offer a few times a week.',
  'prep_camarao':
      'Always fully cooked, never raw. 6–9 months: finely chopped and mixed into something soft, or in a patty. 9+ months: small pieces cut lengthwise. Never in rounds or whole.',
  'prep_arroz':
      'Cook until very soft and serve as pressed balls or mashed with beans. Because of arsenic, cook in plenty of water, drain the excess and rotate with other grains (oats, corn, quinoa).',
  'prep_aveia':
      'Cook with water, breast milk or formula into a thick porridge the baby can scoop by hand or from a pre-loaded spoon. Also in soft pancakes with no sugar.',
  'prep_macarrao':
      'Cook until very soft (a bit past al dente). Large shapes like fusilli and penne are easy to hold; from 9 months, short small pieces. No salt in the water.',
  'prep_pao':
      'Lightly toasted finger-sized strips topped with something moist (avocado, hummus, ricotta). Choose bread with little salt and no sugar. Check the label for milk, egg or sesame.',
  'prep_quinoa':
      'Rinse well before cooking (removes bitterness) and cook until soft. Serve on a pre-loaded spoon, mixed into mashes or in pressed patties the baby can hold.',
  'prep_iogurte_natural':
      'Whole-milk, plain and unsweetened, from 6 months. On a pre-loaded spoon or mixed with mashed fruit. Avoid sweetened kids\' yogurts and yogurt drinks.',
  'prep_queijo':
      'Pasteurized, low-salt cheese only (mozzarella, fresh white cheese). Cubes and large or hard chunks are a choking hazard for young children (CDC): serve it grated, melted or in thin slices. Avoid brie, camembert and salty aged cheeses.',
  'prep_leite_vaca':
      'As a drink, only after 1 year: whole, pasteurized, in a cup, up to about 16 oz (480 ml) a day. Before 1 year, only small amounts in cooking (mash, porridge). Never a substitute for breast milk or formula.',

  // Allergen info
  'allergen_gema_ovo':
      'Contains egg, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'allergen_peixe':
      'Contains fish, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'allergen_ovo_inteiro': 'Contains egg, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'allergen_camarao':
      'Contains shellfish (crustacean), a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'allergen_aveia':
      'Oats are not a common allergen themselves, but they are often cross-contaminated with wheat and are listed among gluten cereals. They can start at 6 months. If celiac disease runs in the family, ask your pediatrician and use certified gluten-free oats.',
  'allergen_macarrao': 'Contains wheat (gluten), a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Celiac disease in the family: check with your pediatrician.',
  'allergen_pao': 'Contains wheat (gluten), a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first. Celiac disease in the family: check with your pediatrician.',
  'allergen_iogurte_natural':
      'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'allergen_queijo':
      'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',
  'allergen_leite_vaca':
      'Contains cow\'s milk protein, a common allergen. Offer it early (around 6 months), in a small amount, one new allergen at a time, ideally in the morning. Watch for 2 hours (hives, swelling, vomiting). If tolerated, keep it in the routine. Severe eczema or a known allergy: talk to your pediatrician first.',

  // Gallery and photos
  'gallery': 'Gallery',
  'noPhotosYet': 'No photos yet',
  'addPhotosHint': 'Add photos of your baby\ntrying new foods!',
  'unlimitedPhotos': 'Unlimited photos',
  'upgradeToPremium': 'Upgrade to Premium',
  'shareGalleryText': 'Check out photos from my baby\'s food introduction journey!',
  'sharePhotoText': 'My baby trying {food}!',
  'deletePhoto': 'Delete photo?',
  'deletePhotoConfirm': 'Do you want to delete this photo?',
  'addPhoto': 'Add photo',
  'takePhoto': 'Take photo',
  'chooseFromGallery': 'Choose from gallery',
  'photos': 'Photos',
  'photoLimitReached': 'Photo limit reached. Upgrade to Premium!',

  // Premium
  'youArePremium': 'You\'re Premium!',
  'premiumActiveDescription': 'Enjoy all unlimited features of the app.',
  'validUntil': 'Valid until',
  'goBack': 'Go Back',
  'goPremium': 'Go Premium',
  'premiumDescription': 'Unlock all features and support app development.',
  'monthlyPlan': 'Monthly',
  'monthlyPlanDescription': '\$4.99/month',
  'yearlyPlan': 'Yearly',
  'yearlyPlanDescription': '\$29.99/year - Save 50%',
  'lifetimePlan': 'Lifetime',
  'lifetimePlanDescription': 'Pay once, use forever',
  'restorePurchases': 'Restore purchases',
  'purchaseDisclaimer': 'Payment will be processed through your app store account.',
  'featureUnlimitedPhotos': 'Unlimited photos',
  'featureMoreRecipes': 'More recipes per food',
  'featureNoAds': 'No ads',
  'featurePrioritySupport': 'Priority support',
  'mostPopular': 'Most Popular',
  'purchaseSuccess': 'Purchase successful!',
  'timesOffered': '{count}x offered',
  'neverOffered': 'Never offered',

  // Celebration
  'firstTime': 'First time!',
  'addedToDiary': 'was added to baby\'s diary!',
  'tapToContinue': 'Continue',

  // Home screen
  'quickActions': 'Quick Actions',
  'addRecordSubtitle': 'Record a new food',
  'progress': 'Progress',
  'foodsTried': 'Foods\nTried',
  'totalRecords': 'Total\nRecords',
  'photosSaved': 'Photos\nSaved',
  'recentActivity': 'Recent Activity',
  'foodsTriedOf': '{tried} of {total}',

  // Onboarding
  'onboardingTitle2': 'Discover Foods',
  'onboardingDesc2': 'Learn what to offer at each stage, in shapes and textures that are safe for your baby\'s age.',
  'onboardingTitle3': 'Record Everything',
  'onboardingDesc3': 'Note acceptance, reactions, and take photos to track progress.',
  'getStarted': 'Get Started',
  'next': 'Next',
  'bestValueBadge': 'BEST VALUE',

  // Tips screen sections
  'sectionGettingStarted': 'Getting Started',
  'sectionSafety': 'Safety',
  'sectionPracticalTips': 'Practical Tips',
  'sectionNutrition': 'Nutrition',

  // Paywall / Premium
  'paywallTitle': 'Unlock BLW Pro',
  'paywallSubtitle': 'Recipes, PDF export and unlimited photos for your baby\'s food journey',
  'paywallFeatureDiary': 'Log every one of your baby\'s meals',
  'paywallFeature1': 'Export the full diary as PDF',
  'paywallFeature2': 'Exclusive recipes for every stage',
  'paywallFeature3': 'Unlimited photos on every record',
  'paywallFeature4': 'No ads, forever',
  'planWeekly': 'Weekly',
  'planYearly': 'Yearly',
  'perWeek': '/week',
  'perYear': '/year',
  'freeTrialBadge': '3 days free',
  'trialNote': '3 days free, then the plan price. Auto-renews, cancel anytime.',
  'continueButton': 'Continue',
  'privacyPolicy': 'Privacy',
  'termsOfUse': 'Terms',
  'restoreSuccess': 'Purchase restored successfully',
  'restoreNone': 'No purchases to restore',
  'restoringPurchases': 'Restoring purchases',
  'premiumActiveTag': 'PREMIUM ACTIVE',
  'premiumActiveTagHint': 'Premium active. Tap to see your subscription',
  'premiumActiveTitle': 'Premium active',
  'premiumOwnedSubtitle': 'Thanks for supporting BLW! Everything is unlocked to follow your baby\'s first foods.',
  'manageSubscription': 'Manage subscription',
  'rateApp': 'Rate the app',
  'freeTrialDay': '{n} day free',
  'freeTrialDays': '{n} days free',
  'freeTrialMonth': '{n} month free',
  'freeTrialMonths': '{n} months free',
  'purchaseUnavailable': 'Store unavailable right now. Please try again.',
  'premiumFeatureTitle': 'Premium Feature',
  'recipesPremiumSubtitle': 'Exclusive recipes for every baby stage',
  'weeklyEquivalent': '{price}/wk',
  'logMealPromptTitle': 'Log this meal?',
  'logMealPromptMessage': 'Want to log what your baby is eating?',
  'logMealPromptYes': 'Log it',
  'logMealPromptNo': 'Just save to gallery',

  // Per-food safety notes (choking risk, how to offer)
  'safety_manga': 'Firm mango is slippery: serve it only very ripe and never in cubes.',
  'safety_pera': 'Firm raw pear is a choking hazard: cook or grate it first.',
  'safety_melao': 'Never as melon balls or cubes: firm melon is a choking hazard.',
  'safety_melancia': 'Seeds out, and no melon balls or small cubes before 9 months: choking risk.',
  'safety_maca': 'Raw apple chunks are one of the top choking hazards.',
  'safety_morango': 'A small, firm whole strawberry is a choking hazard: quarter it.',
  'safety_kiwi': 'Firm kiwi is slippery: serve it only very ripe and soft.',
  'safety_laranja':
      'Whole segments in their membrane are slippery: a choking risk before 18 months.',
  'safety_cenoura': 'Raw carrot (sticks, coins or baby carrots) is a high choking risk.',
  'safety_vagem': 'Raw or undercooked green beans are firm: choking risk.',
  'safety_beterraba': 'Raw beet chunks are hard: choking risk.',
  'safety_inhame': 'Never raw: it contains irritating crystals that only cooking destroys.',
  'safety_tomate': 'Whole or halved cherry tomatoes are a high choking risk.',
  'safety_pepino': 'Cucumber is firm and slippery: never in chunks or thick rounds.',
  'safety_uva': 'Never whole or just halved before age 4.',
  'safety_pessego': 'Firm peach is slippery: cook it before serving.',
  'safety_ameixa': 'Always pitted; prunes only rehydrated and finely chopped.',
  'safety_abacaxi': 'Firm pineapple cubes are a choking hazard.',
  'safety_coco': 'Pieces and flakes of mature coconut are hard: choking risk.',
  'safety_mirtilo':
      'Whole blueberries are round and firm: health agencies list them as a hazard until age 4.',
  'safety_framboesa': 'Flatten first: small whole fruit can cause choking.',
  'safety_amora': 'Firm whole blackberries are a choking hazard: flatten or quarter them.',
  'safety_cereja': 'Never whole or just halved; always pitted.',
  'safety_tangerina': 'Whole segments in their membrane are slippery: choking risk.',
  'safety_goiaba': 'Guava seeds are small and hard: remove all of them.',
  'safety_caqui': 'Firm persimmon is slippery: only very ripe.',
  'safety_damasco': 'Whole dried fruit is hard and sticky: choking risk.',
  'safety_maracuja': 'Unripe fruit and the peel can be toxic: use only ripe passion fruit.',
  'safety_ervilha': 'Firm whole peas can cause choking: flatten them first.',
  'safety_milho': 'Loose kernels are a choking hazard before 12 months; popcorn until age 4.',
  'safety_pimentao': 'Raw bell pepper pieces are firm: choking risk.',
  'safety_quiabo': 'Okra rounds are round and firm: choking risk.',
  'safety_alho':
      'Homemade garlic in oil: keep it refrigerated and use within 4 days (botulism risk).',
  'safety_cogumelo': 'Never raw or foraged; rubbery pieces can cause choking.',
  'safety_mandioca': 'Never raw and never bitter cassava: it has toxins that only cooking removes.',
  'safety_couve_bruxelas': 'Raw or undercooked Brussels sprouts are firm: choking risk.',
  'safety_nectarina': 'Firm nectarine is slippery: cook it before serving.',
  'safety_lichia': 'Toxic seed and a round, slippery fruit: high choking risk. Never unripe.',
  'safety_graviola': 'Soursop seeds are toxic and hard: remove every one.',
  'safety_rabanete': 'Raw radish is firm and crunchy: choking risk.',
  'safety_aspargo': 'Raw or undercooked asparagus is stringy: choking risk.',
  'safety_funcho': 'Raw fennel is hard and stringy: choking risk.',
  'safety_ervilha_torta': 'Raw snap peas are hard and stringy: choking risk.',
  'safety_frango': 'Remove skin, cartilage and loose bones; dry stringy meat is hard to swallow.',
  'safety_carne_bovina':
      'Hard cubes of meat are a choking hazard; the meat should fall apart between your fingers.',
  'safety_gema_ovo': 'Always fully cook eggs until yolk and white are firm (salmonella risk).',
  'safety_peixe':
      'Shark, swordfish and marlin are high in mercury and should never be given to children.',
  'safety_grao_de_bico': 'Whole chickpeas are small, round and firm: a choking hazard for babies.',
  'safety_ovo_inteiro':
      'Never raw or runny egg (salmonella); watch for raw egg in batters and creams.',
  'safety_camarao': 'Rubbery and round: whole shrimp or shrimp rounds are a high choking risk.',
  'safety_salmao': 'Never raw (sushi) or smoked salmon: listeria risk and very salty.',
  'safety_atum': 'Albacore, bigeye and tuna steaks are higher in mercury: choose canned light tuna.',
  'safety_amendoim':
      'Whole nuts, nut pieces and globs of nut butter are choking hazards: thin spread or ground only.',
  'safety_castanha_caju':
      'Whole nuts, nut pieces and globs of nut butter are choking hazards: thin spread or ground only.',
  'safety_amendoa':
      'Whole nuts, nut pieces and globs of nut butter are choking hazards: thin spread or ground only.',
  'safety_nozes':
      'Whole nuts, nut pieces and globs of nut butter are choking hazards: thin spread or ground only.',
  'safety_castanha_para':
      'One Brazil nut has ~70–90 mcg of selenium; the safe upper limit at 7–12 months is 60 mcg/day.',
  'safety_pistache':
      'Whole nuts, nut pieces and globs of nut butter are choking hazards: thin spread or ground only.',
  'safety_macadamia':
      'Whole nuts, nut pieces and globs of nut butter are choking hazards: thin spread or ground only.',
  'safety_arroz':
      'Rice absorbs arsenic: rotate with other grains and never use rice drink instead of milk.',
  'safety_pao':
      'Soft fresh bread can form a sticky ball in the mouth: prefer lightly toasted strips.',
  'safety_arroz_integral':
      'Rice absorbs arsenic: rotate with other grains and never use rice drink instead of milk.',
  'safety_centeio':
      'Soft fresh bread can form a sticky ball in the mouth: prefer lightly toasted strips.',
  'safety_pao_integral':
      'Soft fresh bread can form a sticky ball in the mouth: prefer lightly toasted strips.',
  'safety_queijo':
      'Cubes and firm sticks of cheese are a choking hazard; serve grated or thinly sliced.',
  'safety_leite_vaca':
      'Aim for up to about 500 ml (2 cups) a day. Too much milk curbs appetite, and above ~700 ml (24 oz) a day the risk of iron-deficiency anemia rises.',
  'safety_queijo_fresco': 'Raw-milk cheese (artisanal, farmers\' market) is not safe for babies.',
  'food_uva_passa': 'Raisins',
  'prep_uva_passa':
      'Soak in hot water for 15 minutes, then chop very finely, mash or blend into porridge or plain yogurt. Whole raisins only around age 2, a few at a time.',
  'safety_uva_passa': 'Whole raisins are firm and sticky: high choking risk.',
  'food_azeitona': 'Olive',
  'prep_azeitona':
      'Always pitted. 6 to 9 months: finely chopped or as a paste, mixed into food or on toast. Later, thin rings. Whole only after age 2. It is salty: small amounts.',
  'safety_azeitona': 'Whole olives are round, slippery and may hide a pit: high choking risk.',
  'food_jabuticaba': 'Jaboticaba',
  'prep_jabuticaba':
      'Remove the skin and the seed and serve only the pulp, mashed or mixed into plain yogurt. Never whole: it has the size and shape of a grape.',
  'safety_jabuticaba': 'Whole jaboticaba is like a grape: high choking risk.',
  'food_roma': 'Pomegranate',
  'prep_roma':
      '6 to 12 months: arils crushed or flattened, mixed into plain yogurt or porridge. Whole arils only after 12 months if the child chews well, a few at a time.',
  'safety_roma': 'Whole arils are small and slippery: crush them before 12 months.',
  'food_aipo': 'Celery',
  'prep_aipo':
      'Remove the strings and cook until very soft, in thin half-moons mixed into food. Raw only as very thin slivers after 12 months. Raw sticks only around age 2.',
  'safety_aipo': 'Raw celery is hard and stringy: high choking risk.',
  'food_mel': 'Honey',
  'prep_mel':
      'Never before 1 year, not even cooked or baked into cakes and bread: risk of infant botulism, and the spores survive heat (Brazilian Society of Pediatrics, CDC). Brazil\'s Ministry of Health goes further and recommends no sugar, honey included, before age 2. After that, small amounts and only occasionally.',
  'safety_mel': 'Honey before age 1 can cause infant botulism, a serious illness. Never before 1 year; Brazil\'s Ministry of Health dietary guide recommends waiting until age 2.',
  'food_salsicha': 'Hot dogs and processed meats',
  'prep_salsicha':
      'Processed meats are ultra-processed, very salty and contain nitrites: Brazil\'s Ministry of Health advises not offering them before age 2. Same for sausages, ham and bologna. After that, rarely: hot dogs fully cooked and cut lengthwise into thin strips. Never in coins.',
  'safety_salsicha': 'Hot dog coins are a leading cause of choking deaths in young children.',
  'food_pipoca': 'Popcorn',
  'prep_pipoca':
      'Do not offer before age 4: hulls and unpopped kernels can be inhaled. For babies, use corn as polenta, corn couscous or kernels scraped off a cooked cob.',
  'safety_pipoca': 'Popcorn is on the AAP choking-hazard list until age 4.',
  'food_biscoito_arroz': 'Rice cakes',
  'prep_biscoito_arroz':
      'Choose thin, unsalted, unsweetened ones that dissolve with saliva; break into strips or top with a moist spread. Offer occasionally, not daily, because of arsenic in rice.',
  'safety_biscoito_arroz':
      'Dry hard pieces can choke; avoid versions with rice syrup or sweet coatings.',
  'food_bebidas_vegetais': 'Plant-based drinks (rice, oat, almond, soy)',
  'prep_bebidas_vegetais':
      'Before 1 year, only in small amounts in cooking. After that, as a drink, only unsweetened calcium-fortified soy, with your pediatrician\'s advice. Rice drink: never before age 5.',
  'safety_bebidas_vegetais':
      'Plant drinks do not replace breast milk or formula; rice drink contains arsenic.',
  'allergen_bebidas_vegetais':
      'Soy and almond drinks contain allergens (soy, tree nuts). Introduce the source food first, one at a time, and watch for 2 hours. Known allergy: talk to your pediatrician.',

  // Safety guide (tips, allergens, onboarding, food detail)
  'safetyReadinessTitle': 'Is your baby ready?',
  'safetyReadinessIntro': 'Start around 6 months, when these signs show up together:',
  'safetyReadinessItem1': 'Sits with little or no support',
  'safetyReadinessItem2': 'Holds head and neck steady',
  'safetyReadinessItem3': 'Shows interest in food and opens the mouth when it comes close',
  'safetyReadinessItem4': 'Grabs objects and brings them to the mouth',
  'safetyReadinessItem5': 'No longer pushes food out with the tongue',
  'safetyReadinessFooter':
      'Never before 4 months. Chewing fists or waking at night are not signs of readiness. Premature baby, developmental delay or trouble swallowing? Talk to your pediatrician first.',
  'safetyGagChokeTitle': 'Gagging vs. choking',
  'safetyGagTitle': 'Gagging: normal and protective',
  'safetyGagItem1': 'It\'s loud: baby coughs, retches, eyes water and may turn red',
  'safetyGagItem2':
      'It\'s very common in the first weeks: it\'s how baby learns to chew and swallow',
  'safetyGagItem3': 'Stay calm and close, and let baby work it out',
  'safetyGagItem4': 'Don\'t put your finger in baby\'s mouth: it can push the food further in',
  'safetyChokeTitle': 'Choking: emergency',
  'safetyChokeItem1': 'It\'s silent: baby can\'t cry, cough or breathe properly',
  'safetyChokeItem2': 'May make a high-pitched sound, or no sound at all',
  'safetyChokeItem3': 'Lips, gums or nails turn bluish; baby looks panicked',
  'safetyChokeStepsTitle': 'If your baby is choking (under 1)',
  'safetyChokeStep1':
      'If baby is coughing hard or crying, let them cough and stay with them. Don\'t pat the back or put a finger in the mouth',
  'safetyChokeStep2':
      'If baby can\'t cough, cry or breathe: shout for help and call emergency services (911 in the US, 999 in the UK)',
  'safetyChokeStep3':
      'Lay baby face down along your forearm, head lower than the chest, supporting the jaw',
  'safetyChokeStep4':
      'Give up to 5 firm back blows between the shoulder blades with the heel of your hand',
  'safetyChokeStep5':
      'Turn baby face up and give up to 5 chest thrusts with 2 fingers in the center of the chest, just below the nipple line',
  'safetyChokeStep6':
      'Repeat until the food comes out or help arrives. If baby becomes unresponsive, start CPR',
  'safetyGagChokeCourse':
      'Take an infant first-aid and CPR course before you start solids. Reading is not the same as practicing.',
  'safetyGagChokeReassurance':
      'With safe shapes and supervision, BLW babies don\'t choke more often than spoon-fed babies (BLISS trial, 2016).',
  'safetySetupTitle': 'Safe mealtime setup',
  'safetySetupItem1': 'Always sitting upright in a high chair, strapped in, facing you',
  'safetySetupItem2':
      'An adult watching the whole time: never leave baby eating alone, not even for a minute',
  'safetySetupItem3':
      'Never in the car, stroller or car seat, or while lying down, crawling or walking',
  'safetySetupItem4': 'No screens or games: full attention on the meal',
  'safetySetupItem5':
      'Baby brings food to the mouth at their own pace. Never put pieces in baby\'s mouth or rush them',
  'safetySetupItem6': 'Offer only age-appropriate shapes and check the temperature first',
  'safetyShapesTitle': 'Safe shapes by age',
  'safetyShapesSquishTest':
      'Squish test: does the food squash easily between your thumb and index finger? Then it\'s soft enough.',
  'safetyShapesSixTitle': 'Around 6 months',
  'safetyShapesSixItem1': 'Finger-length sticks or strips: baby holds one end and munches the other',
  'safetyShapesSixItem2': 'Soft enough to squash between thumb and index finger',
  'safetyShapesSixItem3':
      'Big pieces are safer than small ones at this stage: baby still grabs with the whole hand',
  'safetyShapesNineTitle': 'Around 9 months (pincer grasp)',
  'safetyShapesNineItem1': 'Small, soft bite-size pieces, about the size of a chickpea',
  'safetyShapesNineItem2': 'Shredded or finely chopped meat',
  'safetyShapesAnyTitle': 'At any age',
  'safetyShapesAnyItem1':
      'Grapes, cherry tomatoes, olives and other small round foods: always in quarters, lengthwise',
  'safetyShapesAnyItem2': 'Blueberries, chickpeas and beans: flattened',
  'safetyShapesAnyItem3': 'Hard vegetables (carrot, broccoli, potato): cooked until soft',
  'safetyShapesAnyItem4': 'Raw apple and carrot: finely grated only, or cooked in slices',
  'safetyShapesAnyItem5': 'Peanut or nut butter: thinly spread or thinned, never by the spoonful',
  'safetyShapesAnyItem6': 'Remove seeds, pits, fish bones and small bones',
  'safetyShapesAnyItem7': 'Never in coins or rounds (sausage, carrot, firm banana)',
  'safetyShapesExamplesTitle': 'Examples at 6 months',
  'safetyShapesExamplesItem1': 'Watermelon: a large seedless stick',
  'safetyShapesExamplesItem2': 'Banana: half a banana with some peel left as a handle',
  'safetyShapesExamplesItem3': 'Broccoli: large cooked florets, stem as a handle',
  'safetyShapesExamplesItem4': 'Egg: omelet strips or a well-cooked egg in quarters',
  'safetyShapesExamplesItem5': 'Meat: large, tender strips to suck on, or shredded',
  'safetyAvoidTitle': 'What to avoid, and until when',
  'safetyAvoidBefore1Title': 'Before 1 year',
  'safetyAvoidBefore1Item1': 'Honey, not even in baked goods: risk of infant botulism',
  'safetyAvoidBefore1Item2':
      'Cow\'s milk as the main drink (fine in cooking, plain yogurt and cheese)',
  'safetyAvoidBefore1Item3': 'Added salt: set baby\'s portion aside before salting family food',
  'safetyAvoidBefore1Item4': 'Juice, even 100% fruit: offer the whole fruit instead',
  'safetyAvoidBefore2Title': 'Before 2 years',
  'safetyAvoidBefore2Item1': 'Added sugar and sweetened foods or drinks',
  'safetyAvoidBefore2Item2':
      'Ultra-processed foods: cookies, chips, processed meats, soda, chocolate milk',
  'safetyAvoidChokingTitle': 'Choking hazards (until at least age 4)',
  'safetyAvoidChokingItem1':
      'Whole or chopped nuts and peanuts (until age 5): only ground or as a thin spread',
  'safetyAvoidChokingItem2': 'Popcorn, corn kernels, hard candy, gum, marshmallows, gummies',
  'safetyAvoidChokingItem3': 'Whole grapes, cherry tomatoes and olives',
  'safetyAvoidChokingItem4': 'Hot dog or sausage coins and large chunks of cheese',
  'safetyAvoidChokingItem5': 'Chunks of raw carrot, apple and other hard raw fruit or vegetables',
  'safetyAvoidNeverTitle': 'Never for babies and toddlers',
  'safetyAvoidNeverItem1': 'Raw or runny eggs; raw or undercooked meat, fish and shellfish',
  'safetyAvoidNeverItem2': 'Unpasteurized milk and cheese',
  'safetyAvoidNeverItem3':
      'High-mercury fish: shark, swordfish, marlin, king mackerel, bigeye tuna, tilefish',
  'safetyAvoidNeverItem4': 'Rice drinks instead of milk',
  'safetyAllergensTitle': 'Allergens: how to introduce them',
  'safetyAllergensIntro':
      'Egg, peanut, milk, wheat, soy, fish, shellfish, tree nuts and sesame. Offering them early, around 6 months, helps prevent allergies; waiting does not protect.',
  'safetyAllergensItem1': 'One new allergen at a time, at home, in the morning, when baby is well',
  'safetyAllergensItem2': 'Start small (about 1/4 teaspoon), in a safe texture',
  'safetyAllergensItem3':
      'Watch for the next 2 hours and wait 2 to 3 days before the next new allergen',
  'safetyAllergensItem4': 'If it went well, keep offering it a few times a week',
  'safetyAllergensMildTitle': 'Signs of a reaction',
  'safetyAllergensMildText':
      'Red patches or hives, redness around the mouth, swelling of the lips or eyes, vomiting, diarrhea. Stop the food and call your pediatrician.',
  'safetyAllergensEmergencyTitle': 'Emergency',
  'safetyAllergensEmergencyText':
      'Trouble breathing, wheezing, swelling of the tongue or throat, nonstop coughing, hoarse voice, paleness or floppiness: call emergency services right away.',
  'safetyAllergensDoctorFirst':
      'Talk to your pediatrician first if your baby has severe eczema, a diagnosed food allergy or has had a reaction before.',
  'safetyDisclaimer': 'Informational content only. It does not replace your pediatrician\'s advice.',
  'safetyEmergencyLine': 'In an emergency, call your local emergency number.',
  'safetyGuideLink': 'See the safety guide',
  'foodSafetyTitle': 'How to offer it safely',
  'chokingRiskHigh': 'Choking risk: high',
  'chokingRiskModerate': 'Choking risk: medium',
  'foodSafetyFallbackHigh':
      'Choking-risk food. Follow the shape shown for your baby\'s age and never offer it whole or in coins.',
  'foodSafetyAlwaysLine': 'Always seated, always with an adult watching.',
  'safetyCallEmergency': 'Call emergency services',
  'fourYears': '4 years',
  'otherFoods': 'Other',
  'fromOneYear': 'From 1 year',

  // Guidance blocks (tips, recipes) and extra foods
  'sectionRoutine': 'Routine and amounts',
  'sectionDayToDay': 'Day to day',
  'infoExampleDay': 'An example day',
  'twoYears': '2 years',
  'infoHowMuchTitle': 'How much to offer: hunger and fullness',
  'infoHowMuchIntro':
      'You decide what, when and where baby eats. Baby decides whether to eat and how much.',
  'infoHowMuchItem1':
      'Rough amount per lunch or dinner, in total: 6 months, 2-3 tablespoons; 7-8 months, 3-4; 9-11 months, 4-5; 1-2 years, 5-6. It is a starting point, not a target.',
  'infoHowMuchItem2':
      'Hunger signs: leans toward the food, opens the mouth, points at or grabs food, gets excited when seeing food.',
  'infoHowMuchItem3':
      'Fullness signs: turns the head away, closes the mouth, pushes the food or your hand away, slows down, holds food in the mouth without swallowing, plays with it or throws it.',
  'infoHowMuchItem4': 'See fullness signs? End the meal. Don\'t push to finish the plate.',
  'infoHowMuchItem5':
      'No rewards, bribes or distractions (sweets, toys, screens) to make baby eat more.',
  'infoHowMuchItem6':
      'Refused the meal? Don\'t swap it for a snack or a favorite food: wait and offer it again later or at the next meal.',
  'infoHowMuchItem7':
      'Appetite varies day to day. After age 1, growth slows and toddlers often eat less: that is expected. The growth chart at check-ups shows whether they eat enough.',
  'infoMilkDrinksTitle': 'Milk, water and other drinks',
  'infoMilkDrinksIntro':
      'Until age 1, breast milk (or formula) is still the main food. Solids complement it, they don\'t replace it.',
  'infoMilkDrinksItem1':
      'Breast milk: on demand, up to 2 years or beyond. No need to replace it with cow\'s milk or formula.',
  'infoMilkDrinksItem2':
      'Formula: prepare exactly as the label says, never diluted or concentrated, in the amount your pediatrician advises.',
  'infoMilkDrinksItem3':
      'Cow\'s milk: before age 1, only as an ingredient (porridge, mash, baking). As a drink from age 1, whole milk, up to about 500 ml (2 cups) a day; more than that dulls appetite and raises anemia risk.',
  'infoMilkDrinksItem4':
      'In Brazil, \'composto lácteo\' (milk-based drink powder) is neither milk nor formula: it has sugar and additives and isn\'t suitable before age 2. Check the label carefully.',
  'infoMilkDrinksItem5':
      'Water: from 6 months, in an open or transition cup, between meals. Rough guide: about 120-240 ml (4-8 oz) a day from 6 to 12 months and 1-4 cups a day from 1 to 2 years. Use filtered or boiled water.',
  'infoMilkDrinksItem6':
      'Juice: none before age 1, not even fresh. After that, prefer whole fruit; if you offer juice, no more than 120 ml (4 oz) a day, in a cup, with a meal.',
  'infoMilkDrinksItem7':
      'Coconut water, teas and other drinks don\'t replace water. Coffee, maté, black or green tea and soda contain caffeine: none of these until age 2.',
  'infoRoutineTitle': 'Meal routine by age',
  'infoRoutineIntro':
      'Based on Brazil\'s Ministry of Health dietary guide. Breast milk on demand; formula goes in the milk slots.',
  'infoRoutineSub1Title': '6 months',
  'infoRoutineSub1Item1': 'Morning snack: fruit. Lunch: the full plate. Afternoon snack: fruit.',
  'infoRoutineSub1Item2':
      'By 7 months, reach 3 meals: lunch and 2 snacks, or lunch, dinner and 1 snack.',
  'infoRoutineSub1Item3':
      'Food well mashed with a fork (not blended or sieved) or as soft sticks to hold.',
  'infoRoutineSub1Day1': 'Wake-up: breast milk or formula',
  'infoRoutineSub1Day2': 'Morning snack: mango strips',
  'infoRoutineSub1Day3': 'Lunch: rice, mashed beans, ground beef and squash',
  'infoRoutineSub1Day4': 'Afternoon snack: banana',
  'infoRoutineSub1Day5': 'Evening: breast milk or formula',
  'infoRoutineSub2Title': '7 to 8 months',
  'infoRoutineSub2Item1': '4 meals: lunch, dinner and 2 fruit snacks, plus milk.',
  'infoRoutineSub2Item2': 'Less mashed or finely chopped food and more soft pieces to self-feed.',
  'infoRoutineSub2Day1': 'Wake-up: breast milk or formula',
  'infoRoutineSub2Day2': 'Morning snack: papaya strips',
  'infoRoutineSub2Day3': 'Lunch: rice, beans, shredded chicken and carrot + a piece of orange',
  'infoRoutineSub2Day4': 'Afternoon snack: ripe pear strips',
  'infoRoutineSub2Day5': 'Dinner: soft polenta with beef and broccoli',
  'infoRoutineSub2Day6': 'Bedtime: breast milk or formula',
  'infoRoutineSub3Title': '9 to 11 months',
  'infoRoutineSub3Item1': 'Same 4 meals. Chopped family-texture food; shredded meats.',
  'infoRoutineSub3Item2':
      'Small soft pieces to practice the pincer grasp and a baby spoon to try alone.',
  'infoRoutineSub3Day1': 'Wake-up: breast milk or formula',
  'infoRoutineSub3Day2': 'Morning snack: banana with oats',
  'infoRoutineSub3Day3': 'Lunch: rice, lentils, beef and vegetable bites + tangerine',
  'infoRoutineSub3Day4': 'Afternoon snack: seedless watermelon strips',
  'infoRoutineSub3Day5': 'Dinner: pasta with tomato sauce, chicken and zucchini',
  'infoRoutineSub3Day6': 'Bedtime: breast milk or formula',
  'infoRoutineSub4Title': '1 to 2 years',
  'infoRoutineSub4Item1': 'Breakfast, morning snack, lunch, afternoon snack and dinner, plus milk.',
  'infoRoutineSub4Item2':
      'Breakfast and afternoon snack: fruit, or a grain (homemade bread, oats, corn couscous), or a root (cassava, sweet potato, yam).',
  'infoRoutineSub4Item3':
      'Eats the family\'s food in bigger pieces. Their portion leaves the pot before the salt goes in.',
  'infoRoutineSub4Day1': 'Breakfast: milk and corn couscous with egg',
  'infoRoutineSub4Day2': 'Morning snack: guava',
  'infoRoutineSub4Day3': 'Lunch: rice, beans, pot roast, sautéed greens + orange',
  'infoRoutineSub4Day4': 'Afternoon snack: boiled sweet potato and milk',
  'infoRoutineSub4Day5': 'Dinner: chicken and turmeric rice with vegetables',
  'infoRoutineSub4Day6': 'Bedtime: milk',
  'infoRoutineFooter':
      'Times are flexible: what matters is a routine with gaps between meals and no grazing.',
  'infoPlateTitle': 'Build the lunch and dinner plate',
  'infoPlateIntro': 'Brazil\'s dietary guide formula, at every main meal:',
  'infoPlateItem1': '1 grain or root: rice, corn, pasta, potato, cassava, yam, arracacha',
  'infoPlateItem2': '1 legume: beans, lentils, chickpeas, split peas',
  'infoPlateItem3': '1 or more vegetables and greens',
  'infoPlateItem4': '1 meat or egg: beef, chicken, fish, pork, liver or well-cooked egg',
  'infoPlateItem5': 'A small piece of fruit with the meal helps iron absorption',
  'infoPlateItem6':
      'Keep foods separate on the plate so baby learns each flavor and color; moisten with cooking liquid',
  'infoPlateItem7':
      'Season with garlic, onion, herbs and spices; no stock cubes or ready-made seasoning mixes',
  'infoIronSuppTitle': 'Iron and vitamins: what to know',
  'infoIronSuppIntro':
      'Around 6 months baby\'s iron stores run low, and anemia is common at this age.',
  'infoIronSuppItem1':
      'Offer an iron source at every lunch and dinner: red meat, chicken thigh, fish, egg, beans, lentils, chickpeas.',
  'infoIronSuppItem2':
      'Liver is an iron champion but very high in vitamin A: small amounts, 1-2 times a week.',
  'infoIronSuppItem3': 'Add vitamin C at the same meal: orange, guava, tangerine, kiwi, tomato.',
  'infoIronSuppItem4':
      'Too much cow\'s milk, coffee, maté, black tea and cola reduce iron absorption.',
  'infoIronSuppItem5':
      'Iron drops: Brazil\'s pediatric society (SBP) and Ministry of Health recommend preventive iron drops for babies, usually from 6 to 24 months (from 3 months with risk factors; earlier for preemies). Your pediatrician sets the dose.',
  'infoIronSuppItem6':
      'Vitamin D: the AAP and Brazil\'s SBP recommend 400 IU a day in the first year (600 IU after). Check with your pediatrician.',
  'infoIronSuppItem7':
      'Iron drops can darken stools and stain teeth: give with a little water and wipe the mouth afterwards.',
  'infoIronSuppFooter': 'Never give supplements without your pediatrician\'s advice.',
  'infoPoopTitle': 'Poop changes and constipation',
  'infoPoopIntro': 'When solids start, poop changes. It is almost always normal.',
  'infoPoopItem1':
      'Normal: firmer, smellier stools, colored by food (orange from carrot, red from beet, green from greens), with whole bits of beans, corn or tomato skin.',
  'infoPoopItem2':
      'Straining, grimacing and a red face while pooping are common and don\'t mean constipation if the stool comes out soft.',
  'infoPoopItem3':
      'Constipation: hard, pellet-like stools that hurt to pass, or far fewer poops than your baby\'s usual.',
  'infoPoopItem4':
      'What helps: water from a cup several times a day, between meals; fruits like papaya, prunes, pears and kiwi; beans, vegetables, greens and oats.',
  'infoPoopItem5':
      'Prefer whole fruit to juice: strained juice loses the fiber that keeps things moving.',
  'infoPoopItem6':
      'See your pediatrician if there is blood in the stool, intense crying, a very swollen belly, vomiting, more than 10 minutes of straining without success, or no improvement with diet.',
  'infoStorageTitle': 'Storing, freezing and reheating',
  'infoStorageIntro': 'Batch cooking saves time, as long as you follow these rules:',
  'infoStorageItem1':
      'Don\'t leave food cooling on the stove: refrigerate within 1-2 hours, in covered containers.',
  'infoStorageItem2': 'Fridge: use within 2 days. Cooked fish and rice, within 1 day.',
  'infoStorageItem3':
      'Freezer compartment of a single-door fridge: up to 10 days. Separate freezer: up to 30 days. Freeze in ice cube trays or small pots labeled with the date.',
  'infoStorageItem4':
      'Thaw in the fridge or with the microwave\'s defrost setting, never on the counter. Use within 24 hours and never refreeze.',
  'infoStorageItem5':
      'Reheat until steaming all the way through, stir well (microwaves leave hot spots), let it cool and test the temperature. Reheat only once.',
  'infoStorageItem6':
      'Whatever is left on baby\'s plate goes in the bin, even if untouched: don\'t keep it for the next meal.',
  'infoStorageItem7':
      'Expressed breast milk: up to 12 hours on the top shelf of the fridge (never the door) and up to 15 days in the freezer.',
  'infoLabelsTitle': 'Labels: looks like baby food, but isn\'t',
  'infoLabelsIntro':
      'Until age 2, no sugar and no ultra-processed foods. Many products marketed for kids are exactly that.',
  'infoLabelsItem1':
      'Read the ingredient list: 5 or more ingredients, with names you don\'t use at home, signal an ultra-processed food.',
  'infoLabelsItem2':
      'Sugar hides under other names: maltodextrin, dextrose, corn syrup, malt syrup, invert sugar.',
  'infoLabelsItem3':
      'No sweeteners either: aspartame, sucralose, cyclamate, acesulfame, stevia, xylitol and sorbitol are not recommended for children.',
  'infoLabelsItem4':
      'Looks like dairy but isn\'t: flavored yogurt, fromage frais pots, yogurt drinks, chocolate milk, fermented milk drinks and milk-based drink powders.',
  'infoLabelsItem5':
      'Biscuits and crackers, sugary instant cereal mixes, flavored gelatin, boxed juice, chips, nuggets, hot dogs and instant noodles stay off the menu until age 2.',
  'infoLabelsItem6':
      'Ready-made baby food isn\'t needed: home food, mashed or in pieces, is more nutritious and teaches the real taste of food.',
  'infoRoutineChangesTitle': 'Daycare, outings and sick days',
  'infoRoutineChangesSub1Title': 'Daycare and caregivers',
  'infoRoutineChangesSub1Item1':
      'Tell the staff what baby already eats, how (BLW, spoon or both) and any allergies. For allergies, bring a doctor\'s note.',
  'infoRoutineChangesSub1Item2':
      'Ask for the menu: you have the right to see it. Cookies, chocolate drinks and other sweetened drinks shouldn\'t be on it.',
  'infoRoutineChangesSub1Item3':
      'Back home, no need to repeat the meal: check what baby ate, when, and how hungry they are.',
  'infoRoutineChangesSub2Title': 'Outings, parties and eating out',
  'infoRoutineChangesSub2Item1':
      'Bring fruit or a snack baby likes from home: it avoids sweets and chips.',
  'infoRoutineChangesSub2Item2':
      'At restaurants, pick simple dishes (rice, beans, vegetables, grilled meat), ask for no salt when possible and cut to the right shape for age.',
  'infoRoutineChangesSub2Item3':
      'Even away from home: baby seated, an adult watching, never eating in the car or stroller.',
  'infoRoutineChangesSub3Title': 'When baby is sick',
  'infoRoutineChangesSub3Item1':
      'Eating less is normal. Offer breast milk more often and small portions more frequently, in the texture baby prefers.',
  'infoRoutineChangesSub3Item2':
      'With fever, vomiting or diarrhea, offer extra water between meals. There is no need to cut any whole food from the menu.',
  'infoRoutineChangesSub3Item3':
      'During recovery appetite returns, sometimes bigger: increase portions.',
  'infoRoutineChangesSub3Item4':
      'Seek care if baby refuses fluids, has few wet diapers, is very floppy or has trouble breathing.',
  'food_acerola': 'Acerola (Barbados cherry)',
  'prep_acerola':
      'Remove the seeds and serve only the pulp, mashed or stirred into plain yogurt, porridge or another mashed fruit. Never whole: it is small, round and has seeds. Great alongside lunch, as its vitamin C helps iron absorption.',
  'safety_acerola': 'Whole acerola is like a grape and has seeds: high choking risk.',
  'food_acai': 'Açaí (pure pulp)',
  'prep_acai':
      'Use pure, unsweetened, pasteurized pulp stirred into plain yogurt, porridge or mashed banana. Açaí bowls from shops contain guaraná syrup, sugar, granola and condensed milk: not for babies.',
  'safety_acai':
      'Buy pasteurized or blanched pulp from a trusted source: poorly processed açaí has transmitted Chagas disease. The whole berry has a pit: never offer it.',
  'food_pescada': 'Hake / Whiting',
  'prep_pescada':
      'Steam, bake or stew until opaque and easily flaked. 6-9 months: large flakes or mashed with broth. From 9 months: small flakes. Check every flake with your fingers for bones.',
  'safety_pescada': 'Fine bones: check every flake before serving.',
  'allergen_pescada':
      'Fish is a common allergen. The first time, offer it alone, in a small amount, and watch for 2 hours. Hake and whiting are low in mercury and can be served about twice a week.',
  'food_alface': 'Lettuce and raw leafy greens',
  'prep_alface':
      '6-9 months: offer the large lettuce rib to gnaw, or cooked leaves very finely chopped into food. From 9 months: very finely chopped salad with olive oil, and water in a cup nearby. Wash and sanitize leaves first.',
  'safety_alface':
      'Small shreds of raw leaf stick to the roof of the mouth and can be inhaled: chop very finely or offer the large rib.',
  'food_ervas_frescas': 'Fresh herbs (parsley, chives, cilantro, basil)',
  'prep_ervas_frescas':
      'Chop very finely and stir into cooked food, or cook them in. Herbs, garlic and onion are how you add flavor without salt.',
  'safety_ervas_frescas': 'Always chopped, never whole sprigs.',
  'food_suco_fruta': 'Fruit juice',
  'prep_suco_fruta':
      'Before age 1, don\'t offer it, not even fresh: give the fruit. After age 1, prefer whole fruit; if you give juice, fresh, unsweetened, in a cup and with a meal, no more than 120 ml (4 oz) a day. Boxed juice, nectar and powdered drink mixes: never before age 2.',
  'safety_suco_fruta':
      'Juice has the fruit\'s sugar without the fiber: it promotes cavities and spoils appetite for food.',
  'food_iogurte_com_sabor': 'Flavored yogurt, kids\' yogurt pots and yogurt drinks',
  'prep_iogurte_com_sabor':
      'Until age 2, swap them for plain unsweetened whole-milk yogurt with mashed fruit. These products contain sugar, colorings and flavorings, even those marketed for kids.',
  'safety_iogurte_com_sabor':
      'Ultra-processed with added sugar: Brazil\'s dietary guide advises avoiding it until age 2.',
  'allergen_iogurte_com_sabor': 'Made from cow\'s milk (allergen).',
  'food_biscoito_industrializado': 'Packaged biscuits and crackers',
  'prep_biscoito_industrializado':
      'Until age 2, prefer real snacks: fruit, homemade bread, corn couscous, sweet potato or cassava. Packaged biscuits and crackers contain sugar, salt, fat and additives, even the \'plain\' ones.',
  'safety_biscoito_industrializado':
      'Hard biscuits break into dry, sharp crumbs: a choking risk for babies.',
  'allergen_biscoito_industrializado':
      'Contains wheat (gluten) and often milk, egg or soy: read the label.',
  'food_pao_de_queijo': 'Brazilian cheese bread (pão de queijo)',
  'prep_pao_de_queijo':
      'Store-bought ready-to-bake (frozen) cheese bread is ultra-processed: Brazil\'s Ministry of Health advises not offering it before age 2. Homemade, with little salt, can come in after age 1, occasionally: warm not hot, torn into thin strips, one piece at a time, with water in a cup nearby.',
  'safety_pao_de_queijo':
      'Chewy, sticky dough can clump in the mouth: thin strips, one piece at a time, baby seated.',
  'allergen_pao_de_queijo': 'Contains milk (cheese) and egg.',
  'food_cafe_cha': 'Coffee, maté and teas',
  'prep_cafe_cha':
      'Coffee, maté, black and green tea contain caffeine and reduce iron and calcium absorption: none until age 2, not even a splash in milky coffee. Herbal teas (chamomile, lemon balm, mint) are fine from 6 months, without sugar or honey, as long as they don\'t replace water, milk or meals.',
  'safety_cafe_cha':
      'Milky coffee is not a children\'s drink: Brazil\'s dietary guide advises against it before age 2.',
  // One-tap feature poll + "Sugerir uma ideia" (card #375, 08/12/2026)
  'feature_poll.title': 'What do you want to see first?',
  'feature_poll.subtitle': 'One tap answers. The people who use it decide what comes next.',
  'feature_poll.other': 'Something else…',
  'feature_poll.close': 'Close',
  'feature_poll.thanks_title': 'Got it, thank you!',
  'feature_poll.thanks_body': 'Your answer counts toward the next version.',
  'suggest_idea.row': 'Suggest an idea',
  'suggest_idea.title': 'Help decide what\'s next',
  'suggest_idea.subtitle': 'We read every suggestion. The best ones make it into future versions.',
  'suggest_idea.placeholder': 'Tell us what would make a difference in your day',
  'suggest_idea.send': 'Send idea',
  'suggest_idea.cancel': 'Cancel',
  'suggest_idea.success_body': 'Your idea is on the list. If it makes it into a version, you\'ll hear about it here in the app.',
  'suggest_idea.error': 'Couldn\'t send it right now. Your text is still here.',
  'feature_poll.more': 'More',
  'feature_poll.option.weekly_menu': 'Weekly menu by age',
  'feature_poll.option.allergies': 'Allergies',
  'feature_poll.option.more_recipes': 'More recipes',
};

// Spanish translations
const Map<String, String> _esTranslations = {
  // ===== Foods expansion to 120 (2026-08) =====
  'food_nectarina': 'Nectarina',
  'prep_nectarina': 'Muy madura y blanda, sin hueso, en láminas gruesas. Si está firme, cuécela al vapor hasta que se ablande. Desde los 9 meses, trocitos blandos.',
  'food_figo': 'Higo',
  'prep_figo': 'Maduro y blando, lavado, en mitades o cuartos para que el bebé coma la pulpa. Higos secos solo hidratados y muy picados.',
  'food_lichia': 'Lichi',
  'prep_lichia': 'Solo fruta muy madura, sin piel ni hueso, muy picada o en cuartos y aplastada. Ofrécela con una comida, nunca en ayunas. Entera solo después de los 2 años.',
  'food_graviola': 'Guanábana',
  'prep_graviola': 'Pulpa muy madura sin ninguna semilla, aplastada o mezclada en papillas. Cuela las fibras duras. Nunca las semillas: son tóxicas.',
  'food_nabo': 'Nabo',
  'prep_nabo': 'Cocido hasta que esté muy blando, en bastones gruesos o puré. Queda suave y algo dulce. Crudo, no.',
  'food_rabanete': 'Rábano',
  'prep_rabanete': 'Siempre cocido hasta que esté muy blando (crudo es duro y picante): de 6 a 9 meses en mitades grandes o aplastado; después, rodajas finas cocidas. Crudo, solo rallado fino después de los 12 meses.',
  'food_acelga': 'Acelga',
  'prep_acelga': 'Hojas cocidas o salteadas y muy picadas, mezcladas en purés o arroz. Los tallos necesitan más cocción hasta ablandarse; ofrécelos en tiras.',
  'food_aspargo': 'Espárrago',
  'prep_aspargo': 'Espárragos gruesos cocidos enteros hasta que estén muy blandos, sin la base fibrosa, para que el bebé los sujete. Desde los 9 meses, trocitos blandos. Crudos o duros, no.',
  'food_funcho': 'Hinojo',
  'prep_funcho': 'Bulbo asado o al vapor hasta que esté muy blando, en láminas gruesas o picado en la comida. Crudo, solo en láminas muy finas después de los 12 meses. Sabor suave a anís.',
  'food_ervilha_torta': 'Tirabeques',
  'prep_ervilha_torta': 'Quita el hilo y cuécelos hasta que estén muy blandos. De 6 a 9 meses: vaina entera ligeramente aplastada, para sujetar. Desde los 9 meses, trocitos con los guisantes de dentro aplastados. Crudos, no.',
  'food_ovo_codorna': 'Huevo de Codorniz',
  'prep_ovo_codorna': 'Cocínalo bien y corta en cuartos. Nunca entero: la forma redonda es riesgo de atragantamiento.',
  'allergen_ovo_codorna': 'Contiene huevo, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_carne_moida': 'Carne Molida',
  'prep_carne_moida': 'Haz albóndigas blandas y alargadas, bien cocidas, o suelta y húmeda mezclada con purés. Rica en hierro.',
  'food_castanha_para': 'Castaña de Brasil',
  'prep_castanha_para': 'Solo después del año, por el selenio: una sola nuez puede superar el límite diario del bebé. Ofrécela rallada muy fina o en crema lisa diluida, máximo media al día, pocas veces por semana.',
  'allergen_castanha_para': 'Contiene fruto seco, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Introduce cada fruto seco por separado.',
  'food_pistache': 'Pistacho',
  'prep_pistache': 'Como crema diluida o molido como harina sobre la comida. Entero solo después de los 4 años.',
  'allergen_pistache': 'Contiene fruto seco, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Introduce cada fruto seco por separado.',
  'food_macadamia': 'Macadamia',
  'prep_macadamia': 'Como crema diluida o rallada sobre la comida. Muy dura: entera solo después de los 4 años.',
  'allergen_macadamia': 'Contiene fruto seco, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Introduce cada fruto seco por separado.',
  'food_painco': 'Mijo',
  'prep_painco': 'Cocínalo como papilla cremosa o en tortitas prensadas. Sin gluten y fácil de digerir.',
  'food_trigo_sarraceno': 'Trigo Sarraceno',
  'prep_trigo_sarraceno': 'A pesar del nombre, no tiene gluten. Cocínalo bien en papilla o usa la harina en tortitas.',
  'food_pao_sirio': 'Pan de Pita',
  'prep_pao_sirio': 'En tiras, ligeramente calentado o tostado, solo o con crema húmeda (hummus, tahini). Prefiere versiones bajas en sal. Contiene gluten.',
  'allergen_pao_sirio': 'Contiene trigo (gluten), un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Celiaquía en la familia: consulta al pediatra.',
  'food_iogurte_grego': 'Yogur Griego Natural',
  'prep_iogurte_grego': 'Natural y entero, sin azúcar. Más espeso: ideal en cuchara precargada.',
  'allergen_iogurte_grego': 'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_queijo_fresco': 'Queso Fresco',
  'prep_queijo_fresco': 'Solo queso fresco pasteurizado y de productor registrado; el artesanal de leche cruda puede transmitir listeria y brucelosis. Ofrécelo en lonchas finas, aplastado o fundido, y elige versiones bajas en sal.',
  'allergen_queijo_fresco': 'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  // ===== Foods expansion to 100 (2026-08) =====
  'food_uva': 'Uva',
  'prep_uva': 'Córtala SIEMPRE en cuartos a lo largo y, hasta los 9 meses, aplasta cada trozo. Mejor uvas sin semillas. Entera o en mitades es un riesgo grave de atragantamiento hasta los 4 años.',
  'food_pessego': 'Melocotón',
  'prep_pessego': 'Muy maduro y blando, sin hueso, en láminas gruesas con o sin piel. Si está firme, cuécelo al vapor hasta que se ablande. Desde los 9 meses, trocitos blandos.',
  'food_ameixa': 'Ciruela',
  'prep_ameixa': 'Muy madura y blanda, sin hueso, en mitades o láminas gruesas; la piel ayuda a sujetarla. Si está firme, cuécela hasta que se ablande. Desde los 9 meses, trocitos blandos.',
  'food_abacaxi': 'Piña',
  'prep_abacaxi': 'Muy madura, sin cáscara ni centro, en tiras largas y planas. Desde los 9 meses, trocitos blandos. Nunca en dados firmes ni en almíbar. Es ácida: un leve enrojecimiento alrededor de la boca es habitual.',
  'food_coco': 'Coco',
  'prep_coco': 'Hasta los 9 meses: solo coco rallado muy fino y sin azúcar, mezclado en papillas o fruta, o leche de coco en la comida. Desde los 9 meses: tiras finas y blandas. Trozos, láminas y chips solo después de los 18 meses.',
  'food_mirtilo': 'Arándano',
  'prep_mirtilo': 'De 6 a 9 meses: aplastados o cocidos hasta que revienten, mezclados en yogur natural o papilla. Desde los 9 meses: aplasta cada uno entre los dedos. Enteros solo cuando el niño ya mastica bien, siempre vigilado.',
  'food_framboesa': 'Frambuesa',
  'prep_framboesa': 'Muy madura y blanda: aplasta cada una entre los dedos o pártela por la mitad antes de ofrecerla, o aplástala en la papilla. Lávalas bien. Desde los 12 meses, entera si el niño mastica bien.',
  'food_amora': 'Mora',
  'prep_amora': 'Solo muy madura y blanda. Hasta los 9 meses: aplastada o chafada entre los dedos. Desde los 9 meses: en cuartos a lo largo o aplastada. Nunca entera si es firme o grande.',
  'food_cereja': 'Cereza',
  'prep_cereja': 'Siempre sin hueso y en cuartos (o aplastada). Hasta los 9 meses también puede aplastarse y mezclarse en yogur natural o papilla. Nunca entera ni en mitades: misma forma y riesgo que la uva.',
  'food_tangerina': 'Mandarina',
  'prep_tangerina': 'Quita las semillas y la membrana de cada gajo. Hasta los 9 meses: pulpa aplastada o en trozos aplastados. Desde los 9 meses: trocitos de pulpa. Gajos enteros con membrana, solo después de los 18 meses.',
  'food_goiaba': 'Guayaba',
  'prep_goiaba': 'Muy madura y blanda: quita la piel y todas las semillas (saca la pulpa con una cuchara) y ofrécela aplastada o en trozos grandes y blandos. Nunca con semillas.',
  'food_caqui': 'Caqui',
  'prep_caqui': 'Solo muy maduro y blando: pulpa sacada con cuchara o gajos blandos, sin semillas ni el cáliz. Desde los 9 meses, trocitos. El caqui firme resbala y es astringente: espera a que madure.',
  'food_damasco': 'Albaricoque',
  'prep_damasco': 'Fresco: muy maduro, sin hueso, en mitades o aplastado. Seco: remójalo en agua caliente y pícalo muy fino, mezclado en la comida. Orejones enteros solo después de los 2 años.',
  'food_banana_da_terra': 'Plátano macho',
  'prep_banana_da_terra': 'Siempre cocido, asado o a la plancha hasta que esté muy blando, en bastones gruesos o aplastado. Crudo es duro e indigesto. Sin azúcar ni fritura.',
  'food_maracuja': 'Maracuyá',
  'prep_maracuja': 'Solo la pulpa de la fruta bien madura (piel arrugada), mezclada en yogur natural o fruta aplastada, sin azúcar. Las semillas no suelen causar atragantamiento; cuélalas si prefieres.',
  'food_batata': 'Patata',
  'prep_batata': 'Cocida hasta que esté muy blanda, en bastones gruesos o aplastada con un chorrito de aceite de oliva. Sin añadir sal. Patatas fritas y chips, no.',
  'food_espinafre': 'Espinaca',
  'prep_espinafre': 'Cocida o salteada y muy picada, mezclada en purés, arroz, tortilla o tortitas. Las hojas sueltas pueden pegarse al paladar y provocar arcadas, lo cual es normal.',
  'food_couve': 'Col rizada',
  'prep_couve': 'Sin el tallo, salteada y muy picada, mezclada con legumbres, arroz o purés. La hoja cruda o en tiras grandes es difícil de masticar.',
  'food_ervilha': 'Guisantes',
  'prep_ervilha': 'Bien cocidos y aplastados uno a uno, o en puré. Desde los 9 meses, cuando el bebé hace la pinza, pueden ir ligeramente aplastados. Enteros y firmes son pequeños y resbaladizos.',
  'food_milho': 'Maíz',
  'prep_milho': 'De 6 a 12 meses: mazorca cocida cortada en rodajas gruesas, más grandes que la boca del bebé, para roer. Granos sueltos solo después de los 12 meses, aplastados o en la comida. Palomitas, después de los 4 años.',
  'food_pimentao': 'Pimiento',
  'prep_pimentao': 'Asado o al vapor hasta que esté muy blando, sin piel ni semillas, en tiras anchas. Crudo, solo en tiras muy finas después de los 12 meses.',
  'food_berinjela': 'Berenjena',
  'prep_berinjela': 'Asada o salteada en tiras gruesas hasta que esté muy blanda, con la piel, que ayuda a sujetarla. Desde los 9 meses, trocitos blandos.',
  'food_quiabo': 'Quimbombó',
  'prep_quiabo': 'Cocido entero hasta que esté blando y partido a lo largo, o picado en la comida. Nunca en rodajas firmes. Asarlo a fuego alto reduce la baba.',
  'food_repolho': 'Repollo',
  'prep_repolho': 'Cocido hasta que esté muy blando y muy picado, mezclado en otros platos. Crudo es difícil de masticar.',
  'food_cebola': 'Cebolla',
  'prep_cebola': 'Siempre bien cocida o salteada y muy picada, como condimento de la comida familiar. Da sabor sin sal. Aros o trozos crudos, no.',
  'food_alho': 'Ajo',
  'prep_alho': 'Solo cocinado o asado, rallado, muy picado o aplastado, como condimento de la comida familiar desde los 6 meses. Nunca un diente entero crudo. Ayuda al bebé a acostumbrarse a los sabores de casa.',
  'food_cogumelo': 'Champiñón',
  'prep_cogumelo': 'Siempre bien cocinado, nunca crudo. De 6 a 9 meses: champiñones grandes en láminas gruesas para sujetar, o muy picados en la comida. Después, trocitos. Solo comprados, nunca recogidos en el campo.',
  'food_mandioca': 'Yuca',
  'prep_mandioca': 'Usa solo yuca dulce de mesa, pelada y cocida hasta que esté muy blanda. Quita la fibra central y ofrécela en bastones gruesos o aplastada. Nunca cruda.',
  'food_couve_bruxelas': 'Coles de Bruselas',
  'prep_couve_bruxelas': 'Cocidas hasta que estén muy blandas (se aplastan entre los dedos), en cuartos o mitades y ligeramente aplastadas. Asadas con aceite saben mejor. Crudas o duras, no.',
  'food_mandioquinha': 'Arracacha',
  'prep_mandioquinha': 'Cocida hasta que esté muy blanda, en bastones gruesos o puré cremoso. Ligera y fácil de digerir, ideal para empezar.',
  'food_carne_suina': 'Cerdo',
  'prep_carne_suina': 'Cocínalo hasta que se deshebre y sin partes rosadas (lomo o paleta), en tiras grandes y blandas o deshebrado. Rico en hierro y zinc. Evita jamón, bacon, salchichas y otros embutidos.',
  'food_peru': 'Pavo',
  'prep_peru': 'Sirve deshebrado o en tiras blandas del muslo, que es más jugoso. Evita el fiambre de pavo.',
  'food_cordeiro': 'Cordero',
  'prep_cordeiro': 'Cocínalo lento hasta que esté muy tierno, en tiras o deshebrado. Una de las carnes más ricas en hierro.',
  'food_figado': 'Hígado',
  'prep_figado': 'Riquísimo en hierro. Ofrécelo en pequeñas cantidades, 1 vez por semana, bien cocido y aplastado.',
  'food_tilapia': 'Tilapia',
  'prep_tilapia': 'Pescado blanco suave, ideal para empezar. Cocínalo bien, desmenuza y revisa bien las espinas.',
  'allergen_tilapia': 'Contiene pescado, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_salmao': 'Salmón',
  'prep_salmao': 'Rico en omega-3 para el cerebro. Al horno o pochado, en lascas grandes y sin ninguna espina.',
  'allergen_salmao': 'Contiene pescado, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_sardinha': 'Sardina',
  'prep_sardinha': 'Fresca o en lata (en agua, sin sal), aplastada y sin espinas. Llena de omega-3 y calcio.',
  'allergen_sardinha': 'Contiene pescado, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_atum': 'Atún',
  'prep_atum': 'Usa atún claro en lata (listado), al natural y sin sal, desmenuzado y mezclado con puré o papilla. Máximo 1–2 veces por semana. Evita el atún blanco (albacora), el patudo y los filetes de atún.',
  'allergen_atum': 'Contiene pescado, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_tofu': 'Tofu',
  'prep_tofu': 'Ofrece el firme en bastones gruesos, solo o ligeramente dorado. Fuente de proteína y calcio.',
  'allergen_tofu': 'Contiene soja, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_edamame': 'Edamame',
  'prep_edamame': 'Cocínalo bien y aplasta cada grano antes de ofrecerlo, o sirve como pasta. Enteros son riesgo de atragantamiento.',
  'allergen_edamame': 'Contiene soja, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_amendoim': 'Cacahuete',
  'prep_amendoim': 'Solo como crema 100% cacahuete, en capa fina o diluida en papilla. Nunca entero ni en trozos antes de los 4 años.',
  'allergen_amendoim': 'Alérgeno principal. Introducirlo pronto (hacia los 6 meses) y mantenerlo 2–3 veces por semana reduce el riesgo de alergia. Empieza con 1/4 de cucharadita de crema diluida y observa 2 horas. Eczema grave o alergia al huevo: habla con el pediatra ANTES — puede indicar pruebas e introducción a los 4–6 meses.',
  'food_castanha_caju': 'Anacardo',
  'prep_castanha_caju': 'Solo como crema diluida o harina espolvoreada. El anacardo entero está prohibido antes de los 4 años.',
  'allergen_castanha_caju': 'Contiene fruto seco, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Introduce cada fruto seco por separado.',
  'food_amendoa': 'Almendra',
  'prep_amendoa': 'Como crema diluida o harina de almendra en recetas. Nunca entera ni en láminas antes de los 4 años.',
  'allergen_amendoa': 'Contiene fruto seco, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Introduce cada fruto seco por separado.',
  'food_nozes': 'Nuez',
  'prep_nozes': 'Como crema fina o molidas como harina, mezcladas en la comida. Enteras solo después de los 4 años.',
  'allergen_nozes': 'Contiene fruto seco, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Introduce cada fruto seco por separado.',
  'food_gergelim': 'Sésamo (Tahini)',
  'prep_gergelim': 'Ofrécelo como tahini en capa fina sobre pan o diluido en papillas y purés.',
  'allergen_gergelim': 'Contiene sésamo, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_arroz_integral': 'Arroz Integral',
  'prep_arroz_integral': 'Cocínalo muy blando, casi papilla, y ofrécelo en bolitas prensadas. Tiene más arsénico que el blanco: cuécelo en mucha agua, escurre el exceso y alterna con otros cereales.',
  'food_polenta': 'Polenta',
  'prep_polenta': 'Sírvela cremosa en cuchara o firme en bastones a la plancha. Sin queso salado en la preparación.',
  'food_cuscuz': 'Cuscús (maíz o trigo)',
  'prep_cuscuz': 'El cuscús de maíz brasileño no tiene gluten; el marroquí es de trigo. Ofrécelo bien hidratado y húmedo, en cuchara o en bolitas prensadas, sin sal ni mantequilla salada.',
  'allergen_cuscuz': 'Solo el cuscús marroquí (de trigo) es alérgeno y contiene gluten; el de maíz no. Trigo: ofrécelo desde los 6 meses, en poca cantidad, un alimento nuevo a la vez, y observa 2 horas. Celiaquía en la familia o alergia conocida: habla antes con el pediatra.',
  'food_tapioca': 'Tapioca',
  'prep_tapioca': 'Ninguna fuente oficial fija una edad para la tapioca: vale la regla general de la alimentación complementaria, desde los 6 meses (OMS, Ministerio de Salud de Brasil). La masa es elástica y pegajosa, y los alimentos pegajosos están entre los que más causan atragantamiento (CDC): hazla fina y blanda, con relleno húmedo (plátano aplastado, queso). De 6 a 9 meses: tiras anchas; desde los 9 meses, trocitos. Muy seca puede apelmazarse en la boca.',
  'food_cevada': 'Cebada',
  'prep_cevada': 'Cocínala hasta que esté muy blanda, en sopas y guisos. Contiene gluten.',
  'allergen_cevada': 'La cebada contiene gluten. Puede empezar desde los 6 meses, en poca cantidad al principio, un alimento nuevo a la vez; observa 2 horas. Celiaquía en la familia, eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_bulgur': 'Bulgur',
  'prep_bulgur': 'Cocínalo bien hasta que esté blando y húmedo. Ideal en tortitas de verduras. Contiene gluten.',
  'allergen_bulgur': 'Contiene trigo (gluten), un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Celiaquía en la familia: consulta al pediatra.',
  'food_centeio': 'Pan de Centeno',
  'prep_centeio': 'Ofrécelo en tiras ligeramente tostadas. La miga muy fresca puede apelmazarse. Contiene gluten.',
  'allergen_centeio': 'El centeno contiene gluten. Puede empezar desde los 6 meses, en poca cantidad al principio, un alimento nuevo a la vez; observa 2 horas. Celiaquía en la familia, eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_chia': 'Chía',
  'prep_chia': 'Siempre hidratada (remoja 15 min) en papillas, yogur o pudín. Seca puede irritar la garganta.',
  'food_linhaca': 'Linaza',
  'prep_linhaca': 'Úsala molida, espolvoreada en papillas y fruta. La semilla entera no se digiere.',
  'food_pao_integral': 'Pan Integral',
  'prep_pao_integral': 'Tiras ligeramente tostadas son más seguras que la miga fresca. Elige pan sin azúcar y con poca sal.',
  'allergen_pao_integral': 'Contiene trigo (gluten), un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Celiaquía en la familia: consulta al pediatra.',
  'food_queijo_cottage': 'Queso Cottage',
  'prep_queijo_cottage': 'Elige versiones bajas en sodio y sirve en cuchara o mezclado con fruta aplastada.',
  'allergen_queijo_cottage': 'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_ricota': 'Ricotta',
  'prep_ricota': 'Cremosa y baja en sodio. Sirve en cuchara, untada en pan o mezclada con verduras.',
  'allergen_ricota': 'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_kefir': 'Kéfir',
  'prep_kefir': 'Natural, sin azúcar, hecho con leche pasteurizada, en cuchara o mezclado con fruta y papillas. No sustituye la leche materna o la fórmula como bebida antes del año.',
  'allergen_kefir': 'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_manteiga': 'Mantequilla',
  'prep_manteiga': 'Úsala sin sal, para cocinar verduras o en capa fina sobre pan. Grasa buena para energía.',
  'allergen_manteiga': 'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'food_cream_cheese': 'Queso Crema',
  'prep_cream_cheese': 'En capa fina sobre pan o como base cremosa con verduras. Prefiere versiones sin sal añadida.',
  'allergen_cream_cheese': 'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  // App general
  'appTitle': 'Introducción Alimentaria',
  'appSubtitle': 'Guía completa de BLW para tu bebé',

  // Navigation
  'home': 'Inicio',
  'foods': 'Alimentos',
  'foodDiary': 'Diario Alimentario',
  'diaryTab': 'Diario',
  'allergens': 'Alérgenos',
  'blwTips': 'Consejos BLW',

  // Subtitles
  'foodsSubtitle': 'Descubre qué ofrecer en cada etapa',
  'diarySubtitle': 'Registra los alimentos introducidos',
  'allergensSubtitle': 'Alimentos que necesitan atención',
  'tipsSubtitle': 'Aprende las mejores prácticas',
  'infoCardText':
      'La alimentación complementaria empieza alrededor de los 6 meses, manteniendo la lactancia materna.',

  // Food categories
  'fruits': 'Frutas',
  'vegetables': 'Verduras y Legumbres',
  'proteins': 'Proteínas',
  'grains': 'Cereales y Granos',
  'dairy': 'Lácteos',

  // Age groups
  'sixMonths': '6 meses',
  'sevenMonths': '7 meses',
  'eightMonths': '8 meses',
  'nineMonths': '9 meses',
  'tenToTwelveMonths': '10-12 meses',
  'afterOneYear': 'Después de 1 año',
  'fromAge': 'A partir de {age}',

  // Acceptance
  'loved': 'Le encantó',
  'liked': 'Le gustó',
  'neutral': 'Neutro',
  'disliked': 'No le gustó',
  'refused': 'Lo rechazó',

  // Reactions
  'noReaction': 'Sin reacción',
  'mildReaction': 'Leve',
  'moderateReaction': 'Moderada',
  'severeReaction': 'Severa',

  // Food detail
  'category': 'Categoría',
  'babyAge': 'Edad del bebé',
  'startTrialButton': 'Comenzar prueba gratis',
  'notIntroducedYet': 'Aún no introducido',
  'tryNext': 'Prueba a continuación',
  'searchFoods': 'Buscar alimento...',
  'howToPrepare': 'Cómo preparar',
  'allergenWarning': 'Atención: alérgeno',
  'allergenDefaultInfo':
      'Este alimento puede causar una reacción alérgica. La primera vez, ofrécelo solo y en poca cantidad y observa al bebé durante las 2 horas siguientes. Si lo tolera bien, sigue ofreciéndolo con regularidad.',
  'addToDiary': 'Agregar al Diario',

  // Food log
  'noRecordsYet': 'Sin registros aún',
  'startRecording':
      '¡Comienza a registrar los alimentos\nque tu bebé ha probado!',
  'addRecord': 'Agregar Registro',
  'today': 'Hoy',
  'yesterday': 'Ayer',
  'deleteRecord': '¿Eliminar registro?',
  'deleteRecordConfirm': '¿Deseas eliminar el registro de {food}?',
  'cancel': 'Cancelar',
  'delete': 'Eliminar',

  // Food log detail
  'details': 'Detalles',
  'edit': 'Editar',
  'acceptance': 'Aceptación',
  'reaction': 'Reacción',
  'deleteRecordButton': 'Eliminar Registro',

  // Add food log
  'newRecord': 'Nuevo Registro',
  'food': 'Alimento',
  'selectFood': 'Selecciona un alimento',
  'date': 'Fecha',
  'howWasAcceptance': '¿Cómo fue la aceptación?',
  'anyReaction': '¿Hubo alguna reacción?',
  'notes': 'Notas',
  'notesOptional': 'Notas (opcional)',
  'notesHint': 'Ej.: Comió bien en el almuerzo, hizo muecas al principio...',
  'saveRecord': 'Guardar Registro',
  'recordSaved': '¡Registro de {food} guardado!',

  // Allergens screen
  'allergenicFoods': 'Alimentos alergénicos',
  'whatAreAllergens': '¿Qué son los alimentos alergénicos?',
  'allergensExplanation':
      'Huevo, cacahuete, leche, trigo, soja, pescado, marisco, frutos secos y sésamo causan la mayoría de las alergias. Hoy sabemos que ofrecerlos pronto, alrededor de los 6 meses y junto con otros alimentos, ayuda a prevenir alergias; retrasarlos no protege. Introdúcelos de uno en uno y, si va bien, sigue ofreciéndolos varias veces por semana.\n\n¿Eccema grave, alergia diagnosticada o una reacción previa? Consulta antes con tu pediatra.',
  'howToIntroduce': 'Cómo introducirlos',
  'step1': 'Ofrece un alérgeno nuevo cada vez, en casa, por la mañana o a primera hora de la tarde y con el bebé sano, para poder observarlo',
  'step2': 'Empieza con poco (alrededor de 1/4 de cucharadita), mezclado con un alimento que ya come bien',
  'step3': 'Observa durante las 2 horas siguientes y espera 2 o 3 días antes de introducir otro alérgeno nuevo',
  'step4': 'Señales de reacción: manchas rojas o ronchas, hinchazón de labios u ojos, vómitos, diarrea. Suspende el alimento y consulta al pediatra',
  'step5': 'Dificultad para respirar, pitidos, hinchazón de lengua o garganta, tos que no para, palidez o decaimiento: es una emergencia. Llama a emergencias de inmediato (112 en España)',

  // Tips screen
  'whenToStart': '¿Cuándo empezar?',
  'whenToStartContent':
      'La alimentación complementaria empieza alrededor de los 6 meses (nunca antes de los 4), manteniendo la leche materna o de fórmula. Tu bebé está listo cuando muestra todas estas señales a la vez:\n\n• Se sienta con poco o ningún apoyo y sostiene bien la cabeza\n• Muestra interés por la comida\n• Agarra objetos y se los lleva a la boca\n• Ya no empuja la comida hacia fuera con la lengua\n\n¿Bebé prematuro, con retraso en el desarrollo o dificultad para tragar? Planifica el inicio con tu pediatra.',
  'whatIsBLW': '¿Qué es el BLW?',
  'whatIsBLWContent':
      'En el BLW (Baby-Led Weaning), el bebé come solo, con las manos, desde el principio: tú ofreces alimentos seguros, con la forma adecuada para su edad, y él decide qué y cuánto comer.\n\nEsto estimula la autonomía, la coordinación motora y la autorregulación del apetito.\n\nUn estudio con 206 bebés (BLISS, 2016) mostró que, con formas seguras y supervisión, los bebés no se atragantan más que con la papilla en cuchara. El BLW no es la única forma correcta: puedes combinar ambas, dejando que explore con las manos y ofreciéndole también comida con cuchara.',
  'howToCut': '¿Cómo cortar los alimentos?',
  'howToCutContent':
      'Alrededor de los 6 meses (el bebé agarra con toda la mano):\n• Bastones del tamaño de tu dedo, para que sujete un extremo y muerda el otro\n• Tan blandos que se aplasten entre el pulgar y el índice\n\nAlrededor de los 9 meses (pinza):\n• Trocitos pequeños y blandos, del tamaño de un garbanzo\n\nA cualquier edad:\n• Uvas, tomates cherry y otros alimentos pequeños y redondos: siempre cortados en 4 a lo largo\n• Arándanos y garbanzos: aplastados\n• Verduras duras: cocidas hasta que estén blandas. Manzana y zanahoria crudas: solo ralladas\n• Nunca en rodajas (salchicha, zanahoria)',
  'chokingVsGag': 'Arcadas vs. atragantamiento',
  'chokingVsGagContent':
      'ARCADAS: normales y protectoras\n• Son ruidosas: el bebé tose, hace arcadas, le lloran los ojos, puede ponerse rojo\n• Mantén la calma, quédate cerca y deja que lo resuelva\n• No le metas el dedo en la boca: puedes empujar el alimento\n\nATRAGANTAMIENTO (vía aérea bloqueada): emergencia\n• Es silencioso: no puede llorar, toser ni respirar bien\n• Puede hacer un sonido agudo; labios, encías o uñas se ponen azulados\n\nSi tu bebé (menor de 1 año) se atraganta:\n1. Pide ayuda y llama a emergencias (112 en España)\n2. Colócalo boca abajo sobre tu antebrazo, con la cabeza más baja que el pecho, sujetándole la mandíbula\n3. Dale hasta 5 golpes firmes entre los omóplatos con el talón de la mano\n4. Ponlo boca arriba y haz hasta 5 compresiones con 2 dedos en el centro del pecho, justo debajo de la línea de los pezones\n5. Repite hasta que salga el alimento o llegue la ayuda. Si pierde el conocimiento, inicia la RCP\n\nHaz un curso de primeros auxilios para bebés antes de empezar.',
  'forbiddenFoods': 'Alimentos que evitar',
  'forbiddenFoodsContent':
      'ANTES DE 1 AÑO\n• Miel, ni siquiera en recetas (riesgo de botulismo)\n• Leche de vaca como bebida (en preparaciones, yogur natural y queso sí)\n• Sal añadida: separa la porción del bebé antes de salar la comida de la familia\n• Zumo o jugo, aunque sea natural: ofrece la fruta\n\nANTES DE 2 AÑOS\n• Azúcar y alimentos endulzados\n• Ultraprocesados: galletas, snacks, embutidos, refrescos\n\nRIESGO DE ATRAGANTAMIENTO (al menos hasta los 4 años)\n• Frutos secos y cacahuetes enteros (hasta los 5 años): solo molidos o en crema fina\n• Palomitas, caramelos duros, chicle, nubes\n• Uvas y tomates cherry enteros: córtalos en 4 a lo largo\n• Salchicha en rodajas; zanahoria y manzana crudas en trozos\n\nNUNCA PARA EL BEBÉ\n• Huevo crudo o poco hecho; carne, pescado y marisco crudos o poco cocinados\n• Leche y quesos sin pasteurizar\n• Pescados con mucho mercurio: tiburón (cazón), pez espada, marlín, caballa real, atún patudo\n• Bebida de arroz en lugar de leche',
  'importantTips': 'Consejos importantes',
  'importantTipsContent':
      '1. Ofrece el mismo alimento muchas veces (10 a 15) antes de concluir que no le gusta\n\n2. No lo fuerces: respeta sus señales de hambre y saciedad\n\n3. Come junto al bebé: aprende por imitación\n\n4. Mantén un ambiente tranquilo y sin distracciones\n\n5. Ofrece agua en vaso abierto\n\n6. Hasta el año, la leche materna o de fórmula sigue siendo la principal fuente de nutrición. La lactancia puede continuar hasta los 2 años o más',
  'safety': 'Seguridad en la mesa',
  'safetyContent':
      '• Bebé siempre sentado erguido en la trona, frente a ti\n• Un adulto mirando todo el tiempo: nunca lo dejes comiendo solo\n• Nunca le des comida en el coche, en el carrito o en la silla del coche, ni acostado o caminando\n• Sin pantallas ni juegos durante la comida\n• El bebé se lleva la comida a la boca a su ritmo: nunca le metas trozos en la boca\n• Comprueba la temperatura antes de ofrecer\n• Haz un curso de primeros auxilios para bebés',
  'consultPediatrician':
      'Contenido informativo, basado en las recomendaciones de la OMS, la Academia Americana de Pediatría y el NHS. No sustituye la orientación del pediatra de tu bebé: consúltale antes de empezar y siempre que tengas dudas.',
  'patience': 'Paciencia y Persistencia',
  'patienceContent':
      'Es normal que el bebé rechace alimentos nuevos.\n\n• Ofrece el mismo alimento de 10 a 15 veces\n• Cambia la forma de preparación\n• Deja pasar algunos días entre intentos\n• No lo fuerces: respeta sus señales\n• Cada bebé tiene su ritmo\n• Celebra los pequeños logros\n\nLa persistencia con paciencia es clave para una buena relación con la comida.',
  'familyMeals': 'Comidas en Familia',
  'familyMealsContent':
      '¡Comer juntos marca la diferencia!\n\n• El bebé aprende por imitación\n• Incluye al bebé en las comidas familiares\n• Ofrece la misma comida, separando su porción antes de añadir sal\n• Evita distracciones como la tele y el móvil\n• Crea un ambiente tranquilo y positivo\n• Haz de la comida un momento de conexión\n\nLos bebés que comen en familia suelen aceptar mejor los alimentos.',
  'varietyTip': 'Variedad de Sabores',
  'varietyTipContent':
      '¡Cuantos más sabores, mejor!\n\n• Ofrece texturas distintas\n• Varía las formas de preparación\n• Condimenta con sabores naturales: ajo, cebolla, hierbas y especias suaves\n• No escondas el sabor de los alimentos\n• Deja que el bebé explore\n• Sin sal ni azúcar añadidos\n\nLos bebés expuestos a variedad desde pronto suelen ser menos selectivos después.',

  // Recipes
  'recipes': 'Recetas',
  'recipesSubtitle': 'Recetas fáciles y nutritivas para tu bebé',
  'recipe': 'Receta',
  'all': 'Todas',
  'breakfast': 'Desayuno',
  'lunch': 'Almuerzo',
  'dinner': 'Cena',
  'snack': 'Merienda',
  'allergen': 'Alérgeno',
  'ingredients': 'Ingredientes',
  'instructions': 'Instrucciones',
  'tip': 'Consejo',
  'recipeMinAge': '{months}+ meses',
  'recipesSafetyNotice':
      'Sin sal, azúcar ni miel antes de 1 año. Bebé siempre sentado y acompañado. Un alérgeno nuevo cada vez.',

  // No foods message
  'noFoodsAvailable': 'No hay alimentos disponibles',
  'noFoodsForAge': 'para {age}',

  // Food names
  'food_banana': 'Plátano',
  'food_abacate': 'Aguacate',
  'food_manga': 'Mango',
  'food_pera': 'Pera',
  'food_mamao': 'Papaya',
  'food_melao': 'Melón',
  'food_melancia': 'Sandía',
  'food_maca': 'Manzana',
  'food_morango': 'Fresa',
  'food_kiwi': 'Kiwi',
  'food_laranja': 'Naranja',
  'food_batata_doce': 'Boniato',
  'food_cenoura': 'Zanahoria',
  'food_abobora': 'Calabaza',
  'food_chuchu': 'Chayote',
  'food_brocolis': 'Brócoli',
  'food_couve_flor': 'Coliflor',
  'food_abobrinha': 'Calabacín',
  'food_vagem': 'Judias Verdes',
  'food_beterraba': 'Remolacha',
  'food_inhame': 'Ñame',
  'food_tomate': 'Tomate',
  'food_pepino': 'Pepino',
  'food_frango': 'Pollo',
  'food_carne_bovina': 'Carne de Res',
  'food_gema_ovo': 'Yema de Huevo',
  'food_peixe': 'Pescado',
  'food_feijao': 'Frijoles',
  'food_lentilha': 'Lentejas',
  'food_grao_de_bico': 'Garbanzo',
  'food_ovo_inteiro': 'Huevo Entero',
  'food_camarao': 'Camarón',
  'food_arroz': 'Arroz',
  'food_aveia': 'Avena',
  'food_macarrao': 'Pasta',
  'food_pao': 'Pan',
  'food_quinoa': 'Quinoa',
  'food_iogurte_natural': 'Yogur Natural',
  'food_queijo': 'Queso',
  'food_leite_vaca': 'Leche de Vaca',

  // Food preparations
  'prep_banana':
      'Plátano maduro en un trozo del largo de un dedo adulto, con algo de piel abajo como asa (el bebé no come la piel), o aplastado. Desde los 9 meses, trocitos blandos.',
  'prep_abacate':
      'Aguacate maduro en láminas gruesas o gajos; si resbala, rebózalo en avena molida o deja un trozo de piel como asa. También puede aplastarse en la papilla o sobre pan.',
  'prep_manga':
      'Muy madura: en tiras anchas con la piel como asa, o el hueso grande pelado con poca pulpa para que el bebé lo roa. Desde los 9 meses, trocitos blandos. Nunca en dados firmes.',
  'prep_pera':
      'Solo muy madura y blanda (se aplasta con una ligera presión de los dedos), en láminas gruesas sin piel ni semillas. Si está firme, cuécela al vapor o rállala fina.',
  'prep_mamao':
      'Papaya muy madura, sin piel ni semillas, en láminas gruesas o aplastada. Si resbala, rebózala en avena molida. Desde los 9 meses, trocitos blandos.',
  'prep_melao': 'Lava y frota la cáscara antes de cortar. Ofrécelo muy maduro, sin cáscara ni semillas, en tiras largas y planas (medialunas). Desde los 9 meses, trozos finos del tamaño de un dedo.',
  'prep_melancia':
      'Quita todas las semillas. De 6 a 9 meses: bastones gruesos (del ancho de 2 dedos adultos), sin cáscara, para que el bebé los sujete y chupe. Desde los 9 meses: trocitos pequeños. Nunca en bolitas.',
  'prep_maca':
      'Cocida al vapor hasta que se aplaste entre los dedos, en mitades o láminas gruesas sin semillas, o cruda rallada fina. Cruda solo en láminas muy finas después de los 12 meses; trozos crudos, hacia los 2 años.',
  'prep_morango': 'De 6 a 9 meses: fresas grandes, maduras y blandas, enteras y sin hojas, o aplastadas. Desde los 9 meses: láminas finas o en cuartos. Fresa pequeña o firme, siempre en cuartos. Lávalas bien.',
  'prep_kiwi': 'Muy maduro y blando, pelado, en mitades o gajos gruesos a lo largo. Desde los 9 meses: láminas finas o trocitos; si resbala, rebózalo en avena molida.',
  'prep_laranja':
      'De 6 a 9 meses: gajos gruesos en media luna con la cáscara y sin semillas, para sujetar y chupar. Desde los 9 meses: trocitos de pulpa sin membrana, cáscara ni semillas. Mejor la fruta que el zumo.',
  'prep_batata_doce':
      'Cocido o asado hasta que esté muy blando (se aplasta entre los dedos), en bastones gruesos del tamaño de un dedo adulto, con o sin piel, o aplastado. Fuente de vitamina A.',
  'prep_cenoura':
      'Cocida hasta que se aplaste entre los dedos, en bastones gruesos a lo largo (del ancho de 2 dedos adultos), o aplastada. Nunca cruda en bastones ni rodajas. Cruda rallada fina, solo desde los 9 meses y mezclada.',
  'prep_abobora':
      'Al vapor o asada hasta que esté muy blanda, sin semillas, en gajos gruesos con la piel como asa, o aplastada. Dulce y fácil de comer.',
  'prep_chuchu':
      'Pelado y sin la semilla central, cocido hasta que esté muy blando, en bastones gruesos o aplastado. Sabor suave, ideal para empezar.',
  'prep_brocolis':
      'Ramilletes grandes al vapor hasta que estén muy blandos, con el tallo como asa para que el bebé los sujete. Desde los 9 meses, trocitos blandos. Crudo no.',
  'prep_couve_flor':
      'Ramilletes grandes al vapor hasta que estén muy blandos, con el tallo como asa. Desde los 9 meses, trocitos blandos. Cruda no.',
  'prep_abobrinha':
      'Al vapor, asado o a la plancha hasta que esté muy blando, en bastones gruesos con piel (ayuda a sujetar). Desde los 9 meses, trocitos blandos. Crudo no.',
  'prep_vagem':
      'Quita las puntas y el hilo y cuécelas hasta que estén muy blandas (se aplastan entre los dedos). De 6 a 9 meses: enteras, para sujetar. Desde los 9 meses, trocitos. Nunca crudas ni duras.',
  'prep_beterraba':
      'Cocida o asada hasta que esté muy blanda, pelada, en bastones gruesos o gajos, o aplastada. Nunca cruda en trozos. Puede teñir de rojo la orina y las heces: es normal.',
  'prep_inhame':
      'Siempre bien cocido (crudo irrita la boca y la garganta), pelado, aplastado o en bastones blandos. Pélalo con guantes si te pica la piel.',
  'prep_tomate':
      'De 6 a 9 meses: tomate grande y maduro en gajos gruesos, para sujetar y chupar. Desde los 9 meses: trocitos o láminas finas. Tomates cherry, siempre en cuartos a lo largo.',
  'prep_pepino': 'De 6 a 9 meses: pepino partido a lo largo, sin semillas, en un trozo largo para que el bebé lo roa. Desde los 9 meses: medialunas finas. Nunca en dados ni rodajas gruesas.',
  'prep_frango':
      'Cocínalo hasta que esté tierno y sin partes rosadas. 6–9 meses: muslo grande sin piel ni huesecillos sueltos, o desmenuzado fino con algo húmedo. 9+ meses: trocitos blandos. Sin sal.',
  'prep_carne_bovina':
      'Cocínala hasta que se deshaga (olla a presión o cocción lenta). 6–9 meses: tiras grandes, del ancho de dos dedos, para chupar, o deshebrada/molida en el puré. 9+ meses: trocitos blandos. Sin sal.',
  'prep_gema_ovo':
      'Hoy se recomienda ofrecer el huevo entero (yema y clara) bien cocido desde los 6 meses. Yema firme aplastada con leche materna, o tortilla bien hecha en tiras. Nunca blanda, poco hecha ni cruda.',
  'prep_peixe':
      'Elige pescados con poco mercurio: tilapia, salmón, sardina, merluza, bacalao fresco, trucha. Cocínalo bien, desmenuza y revisa las espinas. Nunca tiburón (cazón), pez espada, marlín ni caballa real.',
  'prep_feijao':
      'Cocínalos bien y ofrece los granos aplastados, no solo el caldo (tiene pocos nutrientes). 9+ meses: granos blandos aplastados uno a uno con el tenedor. Condimenta con cebolla, ajo y hierbas, sin sal.',
  'prep_lentilha': 'Cocínalas hasta que se deshagan y ofrécelas aplastadas, en puré espeso o en tortitas blandas. Ricas en hierro: sírvelas con una fruta rica en vitamina C para mejorar la absorción.',
  'prep_grao_de_bico':
      'Hasta los 9 meses: aplastado o como hummus sin sal. 9–12 meses: bien cocido y aplastado uno a uno con el tenedor. Entero solo después del año, cuando ya mastica bien y con supervisión.',
  'prep_ovo_inteiro':
      'Puede empezar a los 6 meses, siempre bien cocido: tortilla bien hecha en tiras o huevo duro en cuartos o aplastado. Yema y clara firmes, nunca blandas. Una vez tolerado, ofrécelo varias veces por semana.',
  'prep_camarao':
      'Siempre bien cocido, nunca crudo. 6–9 meses: picado muy fino y mezclado con algo blando, o en tortita. 9+ meses: trocitos cortados a lo largo. Nunca en rodajas ni entero.',
  'prep_arroz':
      'Cocínalo muy blando y ofrécelo en bolitas prensadas o aplastado con frijoles. Por el arsénico, cuécelo en mucha agua, escurre el exceso y alterna con otros cereales (avena, maíz, quinoa).',
  'prep_aveia':
      'Cocínala con agua, leche materna o fórmula hasta una papilla espesa que el bebé pueda tomar con la mano o con cuchara precargada. También en tortitas blandas sin azúcar.',
  'prep_macarrao':
      'Cocínala hasta que esté muy blanda (un poco más que al dente). Formas grandes como fusilli y penne son fáciles de agarrar; desde 9 meses, trocitos cortos. Sin sal en el agua.',
  'prep_pao':
      'Tiras ligeramente tostadas, del tamaño de un dedo, con algo húmedo encima (aguacate, hummus, ricotta). Elige pan con poca sal y sin azúcar. Revisa la etiqueta por leche, huevo o sésamo.',
  'prep_quinoa':
      'Lávala bien antes de cocinar (quita el amargor) y cocínala hasta que esté blanda. Ofrécela en cuchara precargada, mezclada con purés o en tortitas prensadas que el bebé pueda agarrar.',
  'prep_iogurte_natural':
      'Entero, natural y sin azúcar, desde los 6 meses. En cuchara precargada o mezclado con fruta aplastada. Evita los yogures infantiles azucarados y las bebidas lácteas.',
  'prep_queijo':
      'Solo pasteurizado y con poca sal (mozzarella, queso fresco). Los dados y los trozos grandes o duros son riesgo de atragantamiento en niños pequeños (CDC): ofrécelo rallado, fundido o en lonchas finas. Evita brie, camembert y quesos curados salados.',
  'prep_leite_vaca':
      'Como bebida, solo después del año: entera, pasteurizada, en vaso, hasta unos 400–500 ml al día. Antes del año, solo en poca cantidad en preparaciones (puré, papilla). Nunca sustituye la leche materna o la fórmula.',

  // Allergen info
  'allergen_gema_ovo':
      'Contiene huevo, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'allergen_peixe':
      'Contiene pescado, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'allergen_ovo_inteiro': 'Contiene huevo, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'allergen_camarao':
      'Contiene marisco (crustáceo), un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'allergen_aveia':
      'La avena no es un alérgeno común por sí misma, pero suele contaminarse con trigo y figura entre los cereales con gluten. Puede empezar a los 6 meses. Si hay celiaquía en la familia, consulta al pediatra y usa avena certificada sin gluten.',
  'allergen_macarrao': 'Contiene trigo (gluten), un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Celiaquía en la familia: consulta al pediatra.',
  'allergen_pao': 'Contiene trigo (gluten), un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra. Celiaquía en la familia: consulta al pediatra.',
  'allergen_iogurte_natural':
      'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'allergen_queijo':
      'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',
  'allergen_leite_vaca':
      'Contiene proteína de leche de vaca, un alérgeno común. Ofrécelo pronto (hacia los 6 meses), en poca cantidad, un alérgeno nuevo a la vez, mejor por la mañana. Observa durante 2 horas (ronchas, hinchazón, vómitos). Si lo tolera, mantenlo en la rutina. Eczema grave o alergia conocida: habla antes con el pediatra.',

  // Gallery and photos
  'gallery': 'Galería',
  'noPhotosYet': 'Sin fotos aún',
  'addPhotosHint': '¡Agrega fotos de tu bebé\nprobando nuevos alimentos!',
  'unlimitedPhotos': 'Fotos ilimitadas',
  'upgradeToPremium': 'Actualizar a Premium',
  'shareGalleryText': '¡Mira las fotos de la introducción alimentaria de mi bebé!',
  'sharePhotoText': '¡Mi bebé probando {food}!',
  'deletePhoto': '¿Eliminar foto?',
  'deletePhotoConfirm': '¿Deseas eliminar esta foto?',
  'addPhoto': 'Agregar foto',
  'takePhoto': 'Tomar foto',
  'chooseFromGallery': 'Elegir de la galería',
  'photos': 'Fotos',
  'photoLimitReached': 'Límite de fotos alcanzado. ¡Actualiza a Premium!',

  // Premium
  'youArePremium': '¡Eres Premium!',
  'premiumActiveDescription': 'Disfruta de todas las funciones ilimitadas de la app.',
  'validUntil': 'Válido hasta',
  'goBack': 'Volver',
  'goPremium': 'Hazte Premium',
  'premiumDescription': 'Desbloquea todas las funciones y apoya el desarrollo de la app.',
  'monthlyPlan': 'Mensual',
  'monthlyPlanDescription': '\$4.99/mes',
  'yearlyPlan': 'Anual',
  'yearlyPlanDescription': '\$29.99/año - Ahorra 50%',
  'lifetimePlan': 'Vitalicio',
  'lifetimePlanDescription': 'Paga una vez, usa para siempre',
  'restorePurchases': 'Restaurar compras',
  'purchaseDisclaimer': 'El pago será procesado a través de tu cuenta de la tienda de apps.',
  'featureUnlimitedPhotos': 'Fotos ilimitadas',
  'featureMoreRecipes': 'Más recetas por alimento',
  'featureNoAds': 'Sin anuncios',
  'featurePrioritySupport': 'Soporte prioritario',
  'mostPopular': 'Más Popular',
  'purchaseSuccess': '¡Compra exitosa!',
  'timesOffered': '{count}x ofrecido',
  'neverOffered': 'Nunca ofrecido',

  // Celebration
  'firstTime': '¡Primera vez!',
  'addedToDiary': '¡fue agregado al diario del bebé!',
  'tapToContinue': 'Continuar',

  // Home screen
  'quickActions': 'Acciones Rápidas',
  'addRecordSubtitle': 'Registra un nuevo alimento',
  'progress': 'Progreso',
  'foodsTried': 'Alimentos\nProbados',
  'totalRecords': 'Total de\nRegistros',
  'photosSaved': 'Fotos\nGuardadas',
  'recentActivity': 'Actividad Reciente',
  'foodsTriedOf': '{tried} de {total}',

  // Onboarding
  'onboardingTitle2': 'Descubre Alimentos',
  'onboardingDesc2': 'Descubre qué ofrecer en cada etapa, con la forma y la textura seguras para la edad de tu bebé.',
  'onboardingTitle3': 'Registra Todo',
  'onboardingDesc3': 'Anota la aceptación y las reacciones y toma fotos para seguir su evolución.',
  'getStarted': 'Comenzar',
  'next': 'Siguiente',
  'bestValueBadge': 'MEJOR VALOR',

  // Tips screen sections
  'sectionGettingStarted': 'Primeros Pasos',
  'sectionSafety': 'Seguridad',
  'sectionPracticalTips': 'Consejos Prácticos',
  'sectionNutrition': 'Nutrición',

  // Paywall / Premium
  'paywallTitle': 'Desbloquea BLW Pro',
  'paywallSubtitle': 'Recetas, PDF y fotos ilimitadas para la alimentación de tu bebé',
  'paywallFeatureDiary': 'Registra todas las comidas del bebé',
  'paywallFeature1': 'Exporta el diario completo en PDF',
  'paywallFeature2': 'Recetas exclusivas para cada etapa',
  'paywallFeature3': 'Fotos ilimitadas en cada registro',
  'paywallFeature4': 'Sin anuncios, para siempre',
  'planWeekly': 'Semanal',
  'planYearly': 'Anual',
  'perWeek': '/semana',
  'perYear': '/año',
  'freeTrialBadge': '3 días gratis',
  'trialNote': '3 días gratis, luego el precio del plan. Se renueva automáticamente, cancela cuando quieras.',
  'continueButton': 'Continuar',
  'privacyPolicy': 'Privacidad',
  'termsOfUse': 'Términos',
  'restoreSuccess': 'Compra restaurada con éxito',
  'restoreNone': 'No hay compras para restaurar',
  'restoringPurchases': 'Restaurando compras',
  'premiumActiveTag': 'PREMIUM ACTIVO',
  'premiumActiveTagHint': 'Premium activo. Toca para ver tu suscripción',
  'premiumActiveTitle': 'Premium activo',
  'premiumOwnedSubtitle': '¡Gracias por apoyar BLW! Todo desbloqueado para acompañar la alimentación complementaria.',
  'manageSubscription': 'Gestionar suscripción',
  'rateApp': 'Valorar la app',
  'freeTrialDay': '{n} día gratis',
  'freeTrialDays': '{n} días gratis',
  'freeTrialMonth': '{n} mes gratis',
  'freeTrialMonths': '{n} meses gratis',
  'purchaseUnavailable': 'Tienda no disponible. Inténtalo de nuevo.',
  'premiumFeatureTitle': 'Función Premium',
  'recipesPremiumSubtitle': 'Recetas exclusivas para cada etapa del bebé',
  'weeklyEquivalent': '{price}/sem',
  'logMealPromptTitle': '¿Registrar comida?',
  'logMealPromptMessage': '¿Quieres registrar lo que está comiendo tu bebé?',
  'logMealPromptYes': 'Registrar',
  'logMealPromptNo': 'Solo guardar en galería',

  // Per-food safety notes (choking risk, how to offer)
  'safety_manga': 'El mango firme resbala: ofrécelo solo muy maduro y nunca en dados.',
  'safety_pera': 'La pera cruda firme es riesgo de atragantamiento: cuécela o rállala antes.',
  'safety_melao': 'Nunca en bolitas ni dados: el melón firme es riesgo de atragantamiento.',
  'safety_melancia':
      'Sin semillas, y nada de bolitas ni daditos antes de los 9 meses: riesgo de atragantamiento.',
  'safety_maca': 'La manzana cruda en trozos es uno de los principales riesgos de atragantamiento.',
  'safety_morango':
      'Una fresa pequeña y firme entera es riesgo de atragantamiento: córtala en cuartos.',
  'safety_kiwi': 'El kiwi firme resbala: ofrécelo solo muy maduro y blando.',
  'safety_laranja':
      'Los gajos enteros con su membrana resbalan: riesgo de atragantamiento antes de los 18 meses.',
  'safety_cenoura':
      'La zanahoria cruda (bastones, rodajas o mini) es un riesgo alto de atragantamiento.',
  'safety_vagem': 'Las judías crudas o poco cocidas son duras: riesgo de atragantamiento.',
  'safety_beterraba': 'La remolacha cruda en trozos es dura: riesgo de atragantamiento.',
  'safety_inhame': 'Nunca crudo: contiene cristales irritantes que solo la cocción elimina.',
  'safety_tomate': 'El tomate cherry entero o en mitades es un riesgo alto de atragantamiento.',
  'safety_pepino': 'El pepino es firme y resbaladizo: nunca en dados ni rodajas gruesas.',
  'safety_uva': 'Nunca entera ni en mitades antes de los 4 años.',
  'safety_pessego': 'El melocotón firme resbala: cuécelo antes de ofrecerlo.',
  'safety_ameixa': 'Siempre sin hueso; ciruelas pasas solo hidratadas y muy picadas.',
  'safety_abacaxi': 'Los dados firmes de piña son riesgo de atragantamiento.',
  'safety_coco': 'Los trozos y láminas de coco maduro son duros: riesgo de atragantamiento.',
  'safety_mirtilo':
      'El arándano entero es redondo y firme: las autoridades lo consideran riesgo hasta los 4 años.',
  'safety_framboesa': 'Aplástala antes: la fruta pequeña entera puede atragantar.',
  'safety_amora':
      'La mora entera y firme es riesgo de atragantamiento: aplástala o córtala en cuartos.',
  'safety_cereja': 'Nunca entera ni en mitades; siempre sin hueso.',
  'safety_tangerina': 'Los gajos enteros con membrana resbalan: riesgo de atragantamiento.',
  'safety_goiaba': 'Las semillas de la guayaba son pequeñas y duras: quítalas todas.',
  'safety_caqui': 'El caqui firme resbala: solo muy maduro.',
  'safety_damasco': 'La fruta seca entera es dura y pegajosa: riesgo de atragantamiento.',
  'safety_maracuja': 'La fruta verde y la piel pueden ser tóxicas: usa solo maracuyá maduro.',
  'safety_ervilha': 'El guisante entero y firme puede atragantar: aplástalo antes.',
  'safety_milho':
      'Los granos sueltos son riesgo de atragantamiento antes de los 12 meses; las palomitas, hasta los 4 años.',
  'safety_pimentao': 'El pimiento crudo en trozos es firme: riesgo de atragantamiento.',
  'safety_quiabo': 'Las rodajas de quimbombó son redondas y firmes: riesgo de atragantamiento.',
  'safety_alho':
      'Ajo casero en aceite: siempre en la nevera y como máximo 4 días (riesgo de botulismo).',
  'safety_cogumelo': 'Nunca crudo ni silvestre; los trozos gomosos pueden atragantar.',
  'safety_mandioca': 'Nunca cruda ni yuca amarga: tiene toxinas que solo la cocción elimina.',
  'safety_couve_bruxelas':
      'Las coles de Bruselas crudas o poco cocidas son firmes: riesgo de atragantamiento.',
  'safety_nectarina': 'La nectarina firme resbala: cuécela antes de ofrecerla.',
  'safety_lichia':
      'Hueso tóxico y fruta redonda y resbaladiza: alto riesgo de atragantamiento. Nunca verde.',
  'safety_graviola': 'Las semillas de la guanábana son tóxicas y duras: quítalas todas.',
  'safety_rabanete': 'El rábano crudo es firme y crujiente: riesgo de atragantamiento.',
  'safety_aspargo': 'El espárrago crudo o poco cocido es fibroso: riesgo de atragantamiento.',
  'safety_funcho': 'El hinojo crudo es duro y fibroso: riesgo de atragantamiento.',
  'safety_ervilha_torta': 'Crudos son duros y fibrosos: riesgo de atragantamiento.',
  'safety_frango':
      'Retira piel, cartílagos y huesecillos sueltos; la carne seca y fibrosa cuesta tragarla.',
  'safety_carne_bovina':
      'Los cubos de carne dura son riesgo de atragantamiento; debe deshacerse entre los dedos.',
  'safety_gema_ovo': 'Huevo siempre bien cocido, con yema y clara firmes (riesgo de salmonela).',
  'safety_peixe': 'El cazón es tiburón: tiene mucho mercurio y no debe darse a niños.',
  'safety_grao_de_bico':
      'El garbanzo entero es pequeño, redondo y firme: riesgo de atragantamiento.',
  'safety_ovo_inteiro':
      'Nunca huevo crudo o poco hecho (salmonela); cuidado con masas y cremas con huevo crudo.',
  'safety_camarao':
      'Textura gomosa y forma redonda: el camarón entero o en rodajas es alto riesgo de atragantamiento.',
  'safety_salmao': 'Nunca salmón crudo (sushi) ni ahumado: riesgo de listeria y mucha sal.',
  'safety_atum':
      'El atún blanco, el patudo y los filetes de atún tienen más mercurio: elige el claro en lata.',
  'safety_amendoim':
      'Frutos secos enteros, trozos y pegotes de crema son riesgo de atragantamiento: solo capa fina o molidos.',
  'safety_castanha_caju':
      'Frutos secos enteros, trozos y pegotes de crema son riesgo de atragantamiento: solo capa fina o molidos.',
  'safety_amendoa':
      'Frutos secos enteros, trozos y pegotes de crema son riesgo de atragantamiento: solo capa fina o molidos.',
  'safety_nozes':
      'Frutos secos enteros, trozos y pegotes de crema son riesgo de atragantamiento: solo capa fina o molidos.',
  'safety_castanha_para':
      'Una nuez de Brasil tiene ~70–90 mcg de selenio; el límite seguro a los 7–12 meses es 60 mcg/día.',
  'safety_pistache':
      'Frutos secos enteros, trozos y pegotes de crema son riesgo de atragantamiento: solo capa fina o molidos.',
  'safety_macadamia':
      'Frutos secos enteros, trozos y pegotes de crema son riesgo de atragantamiento: solo capa fina o molidos.',
  'safety_arroz':
      'El arroz absorbe arsénico: alterna con otros cereales y no uses bebida de arroz en lugar de leche.',
  'safety_pao':
      'La miga fresca forma una bola pegajosa en la boca: mejor tiras ligeramente tostadas.',
  'safety_arroz_integral':
      'El arroz absorbe arsénico: alterna con otros cereales y no uses bebida de arroz en lugar de leche.',
  'safety_centeio':
      'La miga fresca forma una bola pegajosa en la boca: mejor tiras ligeramente tostadas.',
  'safety_pao_integral':
      'La miga fresca forma una bola pegajosa en la boca: mejor tiras ligeramente tostadas.',
  'safety_queijo':
      'Los dados y bastones firmes de queso son riesgo de atragantamiento; ofrécelo rallado o en lonchas finas.',
  'safety_leite_vaca':
      'Lo ideal es hasta unos 500 ml al día. El exceso de leche quita el apetito y, por encima de ~700 ml/día, sube el riesgo de anemia por falta de hierro.',
  'safety_queijo_fresco': 'El queso de leche cruda (artesanal, de mercado) no es seguro para bebés.',
  'food_uva_passa': 'Pasas',
  'prep_uva_passa':
      'Remójalas en agua caliente 15 minutos y pícalas muy finas, aplástalas o tritúralas en papilla o yogur natural. Enteras solo hacia los 2 años, pocas cada vez.',
  'safety_uva_passa': 'Las pasas enteras son duras y pegajosas: alto riesgo de atragantamiento.',
  'food_azeitona': 'Aceituna',
  'prep_azeitona':
      'Siempre sin hueso. De 6 a 9 meses: muy picada o en paté, mezclada en la comida o sobre pan. Después, aros finos. Entera solo después de los 2 años. Es salada: poca cantidad.',
  'safety_azeitona':
      'La aceituna entera es redonda, resbaladiza y puede tener hueso: alto riesgo de atragantamiento.',
  'food_jabuticaba': 'Jabuticaba',
  'prep_jabuticaba':
      'Quita la piel y la semilla y ofrece solo la pulpa, aplastada o mezclada en yogur natural. Nunca entera: tiene el tamaño y la forma de una uva.',
  'safety_jabuticaba': 'La jabuticaba entera es como una uva: alto riesgo de atragantamiento.',
  'food_roma': 'Granada',
  'prep_roma':
      'De 6 a 12 meses: granos chafados o aplastados, mezclados en yogur natural o papilla. Granos enteros solo después de los 12 meses si el niño mastica bien, pocos cada vez.',
  'safety_roma': 'Los granos enteros son pequeños y resbaladizos: aplástalos antes de los 12 meses.',
  'food_aipo': 'Apio',
  'prep_aipo':
      'Quita las hebras y cuécelo hasta que esté muy blando, en medialunas finas mezcladas en la comida. Crudo, solo en láminas muy finas después de los 12 meses. Bastones crudos, hacia los 2 años.',
  'safety_aipo': 'El apio crudo es duro y fibroso: alto riesgo de atragantamiento.',
  'food_mel': 'Miel',
  'prep_mel':
      'Prohibida antes del año, ni cocida ni horneada en bizcochos o panes: riesgo de botulismo infantil, y las esporas resisten el calor (Sociedad Brasileña de Pediatría, CDC). El Ministerio de Salud de Brasil va más allá y recomienda no ofrecer azúcar, tampoco miel, antes de los 2 años. Después, poca cantidad y de vez en cuando.',
  'safety_mel': 'La miel antes del año puede causar botulismo infantil, que es grave. Nunca antes del año; la guía alimentaria del Ministerio de Salud de Brasil recomienda esperar hasta los 2 años.',
  'food_salsicha': 'Salchichas y embutidos',
  'prep_salsicha':
      'Los embutidos son ultraprocesados, con mucha sal y nitritos: el Ministerio de Salud de Brasil recomienda no ofrecerlos antes de los 2 años. Igual para chorizo, jamón y mortadela. Después, rara vez: la salchicha bien cocida y cortada a lo largo en tiras finas. Nunca en rodajas.',
  'safety_salsicha':
      'La salchicha en rodajas es una de las principales causas de muerte por atragantamiento en niños pequeños.',
  'food_pipoca': 'Palomitas',
  'prep_pipoca':
      'No la ofrezcas antes de los 4 años: cáscaras y granos sin reventar pueden aspirarse. Para bebés, usa el maíz en polenta, cuscús de maíz o granos raspados de la mazorca cocida.',
  'safety_pipoca':
      'Las palomitas están en la lista de riesgo de atragantamiento de la AAP hasta los 4 años.',
  'food_biscoito_arroz': 'Tortitas de arroz',
  'prep_biscoito_arroz':
      'Elige las finas, sin sal ni azúcar, que se deshacen con saliva; pártelas en tiras o úntales una crema húmeda. Ofrécelas de vez en cuando, no a diario, por el arsénico del arroz.',
  'safety_biscoito_arroz':
      'Los trozos secos y duros pueden atragantar; evita las versiones con sirope de arroz o cobertura dulce.',
  'food_bebidas_vegetais': 'Bebidas vegetales (arroz, avena, almendra, soja)',
  'prep_bebidas_vegetais':
      'Antes del año, solo en poca cantidad en preparaciones. Después, como bebida, solo soja enriquecida con calcio y sin azúcar, con orientación del pediatra. Bebida de arroz: nunca antes de los 5 años.',
  'safety_bebidas_vegetais':
      'Las bebidas vegetales no sustituyen la leche materna ni la fórmula; la de arroz tiene arsénico.',
  'allergen_bebidas_vegetais':
      'Las bebidas de soja y de almendra contienen alérgenos (soja, frutos secos). Introduce antes el alimento de origen, uno a la vez, y observa 2 horas. Alergia conocida: habla con el pediatra.',

  // Safety guide (tips, allergens, onboarding, food detail)
  'safetyReadinessTitle': '¿Está listo tu bebé?',
  'safetyReadinessIntro': 'Empieza alrededor de los 6 meses, cuando aparezcan juntas estas señales:',
  'safetyReadinessItem1': 'Se sienta con poco o ningún apoyo',
  'safetyReadinessItem2': 'Sostiene bien la cabeza y el cuello',
  'safetyReadinessItem3': 'Muestra interés por la comida y abre la boca cuando se acerca',
  'safetyReadinessItem4': 'Agarra objetos y se los lleva a la boca',
  'safetyReadinessItem5': 'Ya no empuja la comida hacia fuera con la lengua',
  'safetyReadinessFooter':
      'Nunca antes de los 4 meses. Morderse las manos o despertarse de noche no son señales de que esté listo. ¿Bebé prematuro, con retraso en el desarrollo o dificultad para tragar? Consulta antes con tu pediatra.',
  'safetyGagChokeTitle': 'Arcadas vs. atragantamiento',
  'safetyGagTitle': 'Arcadas: normales y protectoras',
  'safetyGagItem1':
      'Son ruidosas: el bebé tose, hace arcadas, le lloran los ojos y puede ponerse rojo',
  'safetyGagItem2': 'Son muy frecuentes las primeras semanas: así aprende a masticar y tragar',
  'safetyGagItem3': 'Mantén la calma, quédate cerca y deja que lo resuelva',
  'safetyGagItem4': 'No le metas el dedo en la boca: puedes empujar el alimento',
  'safetyChokeTitle': 'Atragantamiento: emergencia',
  'safetyChokeItem1': 'Es silencioso: el bebé no puede llorar, toser ni respirar bien',
  'safetyChokeItem2': 'Puede hacer un sonido agudo o ningún sonido',
  'safetyChokeItem3': 'Labios, encías o uñas se ponen azulados; tiene cara de pánico',
  'safetyChokeStepsTitle': 'Si tu bebé se atraganta (menor de 1 año)',
  'safetyChokeStep1':
      'Si tose con fuerza o llora, deja que tosa y quédate a su lado. No le des palmadas ni le metas el dedo en la boca',
  'safetyChokeStep2':
      'Si no puede toser, llorar ni respirar: pide ayuda y llama a emergencias (112 en España)',
  'safetyChokeStep3':
      'Colócalo boca abajo sobre tu antebrazo, con la cabeza más baja que el pecho, sujetándole la mandíbula',
  'safetyChokeStep4': 'Dale hasta 5 golpes firmes entre los omóplatos con el talón de la mano',
  'safetyChokeStep5':
      'Ponlo boca arriba y haz hasta 5 compresiones con 2 dedos en el centro del pecho, justo debajo de la línea de los pezones',
  'safetyChokeStep6':
      'Repite hasta que salga el alimento o llegue la ayuda. Si pierde el conocimiento, inicia la RCP',
  'safetyGagChokeCourse':
      'Haz un curso de primeros auxilios y RCP para bebés antes de empezar. Leer no sustituye a practicar.',
  'safetyGagChokeReassurance':
      'Con formas seguras y supervisión, los bebés en BLW no se atragantan más que los alimentados con cuchara (estudio BLISS, 2016).',
  'safetySetupTitle': 'Comida segura',
  'safetySetupItem1': 'Siempre sentado erguido en la trona, con el arnés abrochado, frente a ti',
  'safetySetupItem2': 'Un adulto mirando todo el tiempo: nunca lo dejes comiendo solo, ni un minuto',
  'safetySetupItem3':
      'Nunca en el coche, en el carrito o en la silla del coche, ni acostado, gateando o caminando',
  'safetySetupItem4': 'Sin pantallas ni juegos: atención total a la comida',
  'safetySetupItem5':
      'El bebé se lleva la comida a la boca a su ritmo. Nunca le metas trozos en la boca ni le metas prisa',
  'safetySetupItem6': 'Ofrece solo formas adecuadas a su edad y comprueba antes la temperatura',
  'safetyShapesTitle': 'Formas seguras por edad',
  'safetyShapesSquishTest':
      'Prueba del dedo: ¿el alimento se aplasta fácilmente entre tu pulgar y tu índice? Entonces está lo bastante blando.',
  'safetyShapesSixTitle': 'Alrededor de los 6 meses',
  'safetyShapesSixItem1':
      'Bastones o tiras del tamaño de tu dedo: el bebé sujeta un extremo y muerde el otro',
  'safetyShapesSixItem2': 'Tan blandos que se aplasten entre el pulgar y el índice',
  'safetyShapesSixItem3':
      'En esta etapa, los trozos grandes son más seguros que los pequeños: aún agarra con toda la mano',
  'safetyShapesNineTitle': 'Alrededor de los 9 meses (pinza)',
  'safetyShapesNineItem1': 'Trocitos pequeños y blandos, del tamaño de un garbanzo',
  'safetyShapesNineItem2': 'Carne desmenuzada o muy picada',
  'safetyShapesAnyTitle': 'A cualquier edad',
  'safetyShapesAnyItem1':
      'Uvas, tomates cherry, aceitunas y otros alimentos pequeños y redondos: siempre en 4, a lo largo',
  'safetyShapesAnyItem2': 'Arándanos, garbanzos y alubias: aplastados',
  'safetyShapesAnyItem3':
      'Verduras duras (zanahoria, brócoli, patata): cocidas hasta que estén blandas',
  'safetyShapesAnyItem4': 'Manzana y zanahoria crudas: solo ralladas finas, o cocidas en láminas',
  'safetyShapesAnyItem5':
      'Crema de cacahuete o de frutos secos: en capa fina o diluida, nunca a cucharadas',
  'safetyShapesAnyItem6': 'Quita semillas, huesos de fruta, espinas y huesecillos',
  'safetyShapesAnyItem7': 'Nunca en rodajas (salchicha, zanahoria, plátano firme)',
  'safetyShapesExamplesTitle': 'Ejemplos a los 6 meses',
  'safetyShapesExamplesItem1': 'Sandía: un bastón grande y sin pepitas',
  'safetyShapesExamplesItem2': 'Plátano: medio plátano con un poco de piel como mango',
  'safetyShapesExamplesItem3': 'Brócoli: ramilletes grandes cocidos, con el tallo como mango',
  'safetyShapesExamplesItem4': 'Huevo: tortilla en tiras o huevo bien cocido en cuartos',
  'safetyShapesExamplesItem5': 'Carne: tiras grandes y tiernas para chupar, o desmenuzada',
  'safetyAvoidTitle': 'Qué evitar y hasta cuándo',
  'safetyAvoidBefore1Title': 'Antes de 1 año',
  'safetyAvoidBefore1Item1': 'Miel, ni siquiera en recetas: riesgo de botulismo infantil',
  'safetyAvoidBefore1Item2':
      'Leche de vaca como bebida principal (en preparaciones, yogur natural y queso sí)',
  'safetyAvoidBefore1Item3':
      'Sal añadida: separa la porción del bebé antes de salar la comida de la familia',
  'safetyAvoidBefore1Item4': 'Zumo o jugo, aunque sea natural: ofrece la fruta',
  'safetyAvoidBefore2Title': 'Antes de 2 años',
  'safetyAvoidBefore2Item1': 'Azúcar y alimentos o bebidas endulzados',
  'safetyAvoidBefore2Item2':
      'Ultraprocesados: galletas, snacks, embutidos, refrescos, batidos de cacao',
  'safetyAvoidChokingTitle': 'Riesgo de atragantamiento (al menos hasta los 4 años)',
  'safetyAvoidChokingItem1':
      'Frutos secos y cacahuetes enteros o en trozos (hasta los 5 años): solo molidos o en crema fina',
  'safetyAvoidChokingItem2': 'Palomitas, granos de maíz, caramelos duros, chicle, nubes, gominolas',
  'safetyAvoidChokingItem3': 'Uvas, tomates cherry y aceitunas enteros',
  'safetyAvoidChokingItem4': 'Salchicha en rodajas y trozos grandes de queso',
  'safetyAvoidChokingItem5': 'Trozos de zanahoria, manzana y otras frutas o verduras duras y crudas',
  'safetyAvoidNeverTitle': 'Nunca para bebés y niños pequeños',
  'safetyAvoidNeverItem1':
      'Huevo crudo o con yema líquida; carne, pescado y marisco crudos o poco cocinados',
  'safetyAvoidNeverItem2': 'Leche y quesos sin pasteurizar',
  'safetyAvoidNeverItem3':
      'Pescados con mucho mercurio: tiburón (cazón), pez espada, marlín, caballa real, atún patudo',
  'safetyAvoidNeverItem4': 'Bebida de arroz en lugar de leche',
  'safetyAllergensTitle': 'Alérgenos: cómo introducirlos',
  'safetyAllergensIntro':
      'Huevo, cacahuete, leche, trigo, soja, pescado, marisco, frutos secos y sésamo. Ofrecerlos pronto, alrededor de los 6 meses, ayuda a prevenir alergias; retrasarlos no protege.',
  'safetyAllergensItem1': 'Un alérgeno nuevo cada vez, en casa, por la mañana y con el bebé sano',
  'safetyAllergensItem2':
      'Empieza con poco (alrededor de 1/4 de cucharadita), con una textura segura',
  'safetyAllergensItem3':
      'Observa las 2 horas siguientes y espera 2 o 3 días antes del próximo alérgeno nuevo',
  'safetyAllergensItem4': 'Si fue bien, sigue ofreciéndolo varias veces por semana',
  'safetyAllergensMildTitle': 'Señales de reacción',
  'safetyAllergensMildText':
      'Manchas rojas o ronchas, enrojecimiento alrededor de la boca, hinchazón de labios u ojos, vómitos, diarrea. Suspende el alimento y consulta al pediatra.',
  'safetyAllergensEmergencyTitle': 'Emergencia',
  'safetyAllergensEmergencyText':
      'Dificultad para respirar, pitidos, hinchazón de lengua o garganta, tos que no para, voz ronca, palidez o decaimiento: llama a emergencias de inmediato (112 en España).',
  'safetyAllergensDoctorFirst':
      'Consulta antes con el pediatra si tu bebé tiene eccema grave, una alergia alimentaria diagnosticada o ya tuvo una reacción.',
  'safetyDisclaimer': 'Contenido informativo. No sustituye la orientación del pediatra de tu bebé.',
  'safetyEmergencyLine':
      'En caso de emergencia, llama al 112 o al número de emergencias de tu país.',
  'safetyGuideLink': 'Ver la guía de seguridad',
  'foodSafetyTitle': 'Cómo ofrecerlo con seguridad',
  'chokingRiskHigh': 'Riesgo de atragantamiento: alto',
  'chokingRiskModerate': 'Riesgo de atragantamiento: medio',
  'foodSafetyFallbackHigh':
      'Alimento con riesgo de atragantamiento. Sigue la forma indicada para su edad y nunca lo ofrezcas entero ni en rodajas.',
  'foodSafetyAlwaysLine': 'Siempre sentado y siempre con un adulto mirando.',
  'safetyCallEmergency': 'Llamar a emergencias',
  'fourYears': '4 años',
  'otherFoods': 'Otros',
  'fromOneYear': 'A partir de 1 año',

  // Guidance blocks (tips, recipes) and extra foods
  'sectionRoutine': 'Rutina y cantidades',
  'sectionDayToDay': 'Día a día',
  'infoExampleDay': 'Un día de ejemplo',
  'twoYears': '2 años',
  'infoHowMuchTitle': 'Cuánto ofrecer: hambre y saciedad',
  'infoHowMuchIntro': 'Tú decides qué, cuándo y dónde come el bebé. Él decide si come y cuánto.',
  'infoHowMuchItem1':
      'Cantidad orientativa por comida o cena, en total: 6 meses, 2-3 cucharadas; 7-8 meses, 3-4; 9-11 meses, 4-5; de 1 a 2 años, 5-6. Es un punto de partida, no una meta.',
  'infoHowMuchItem2':
      'Señales de hambre: se inclina hacia la comida, abre la boca, señala o coge el alimento, se emociona al ver la comida.',
  'infoHowMuchItem3':
      'Señales de saciedad: gira la cara, cierra la boca, aparta la comida o tu mano, come más despacio, retiene la comida en la boca sin tragar, juega con ella o la tira.',
  'infoHowMuchItem4':
      '¿Ves señales de saciedad? Termina la comida. No insistas en que deje el plato limpio.',
  'infoHowMuchItem5':
      'Nada de premios, chantajes ni distracciones (dulces, juguetes, pantallas) para que coma más.',
  'infoHowMuchItem6':
      '¿Rechazó la comida? No la cambies por un tentempié o su comida favorita: espera y vuelve a ofrecerla más tarde o en la siguiente comida.',
  'infoHowMuchItem7':
      'El apetito cambia de un día a otro. Después del año el bebé crece más despacio y suele comer menos: es lo esperado. La curva de crecimiento en las revisiones muestra si come lo suficiente.',
  'infoMilkDrinksTitle': 'Leche, agua y otras bebidas',
  'infoMilkDrinksIntro':
      'Hasta el año, la leche materna (o la fórmula) sigue siendo el alimento principal. La comida la complementa, no la sustituye.',
  'infoMilkDrinksItem1':
      'Leche materna: a demanda, hasta los 2 años o más. No hace falta sustituirla por leche de vaca ni por fórmula.',
  'infoMilkDrinksItem2':
      'Fórmula: prepárala exactamente como indica la etiqueta, sin diluir ni concentrar, en la cantidad que indique el pediatra.',
  'infoMilkDrinksItem3':
      'Leche de vaca: antes del año, solo como ingrediente (papilla, puré, bizcocho). Como bebida desde el año, entera y hasta unos 500 ml al día; más que eso quita el apetito y favorece la anemia.',
  'infoMilkDrinksItem4':
      'Las bebidas lácteas en polvo (\'composto lácteo\' en Brasil) no son leche ni fórmula: llevan azúcar y aditivos y no son adecuadas antes de los 2 años. Lee bien la etiqueta.',
  'infoMilkDrinksItem5':
      'Agua: desde los 6 meses, en vaso abierto o de transición, entre comidas. Orientación: unos 120-240 ml al día de 6 a 12 meses y de 1 a 4 vasos al día de 1 a 2 años. Usa agua filtrada o hervida.',
  'infoMilkDrinksItem6':
      'Zumo: nada antes del año, ni natural. Después, mejor la fruta entera; si lo ofreces, como mucho 120 ml al día, en vaso y con una comida.',
  'infoMilkDrinksItem7':
      'El agua de coco, las infusiones y otras bebidas no sustituyen al agua. El café, el mate, el té negro o verde y los refrescos llevan cafeína: nada de eso hasta los 2 años.',
  'infoRoutineTitle': 'Rutina de comidas por edad',
  'infoRoutineIntro':
      'Según la guía alimentaria del Ministerio de Salud de Brasil. Leche materna a demanda; la fórmula ocupa los momentos de leche.',
  'infoRoutineSub1Title': '6 meses',
  'infoRoutineSub1Item1': 'Media mañana: fruta. Comida: el plato completo. Merienda: fruta.',
  'infoRoutineSub1Item2':
      'Antes de los 7 meses, llega a 3 comidas: comida y 2 tentempiés, o comida, cena y 1 tentempié.',
  'infoRoutineSub1Item3':
      'Comida bien aplastada con tenedor (sin triturar ni colar) o en bastones blandos para coger con la mano.',
  'infoRoutineSub1Day1': 'Al despertar: leche materna o fórmula',
  'infoRoutineSub1Day2': 'Media mañana: mango en tiras',
  'infoRoutineSub1Day3': 'Comida: arroz, alubias aplastadas, carne picada y calabaza',
  'infoRoutineSub1Day4': 'Merienda: plátano',
  'infoRoutineSub1Day5': 'Noche: leche materna o fórmula',
  'infoRoutineSub2Title': '7 y 8 meses',
  'infoRoutineSub2Item1': '4 comidas: comida, cena y 2 tentempiés de fruta, además de la leche.',
  'infoRoutineSub2Item2':
      'Comida menos aplastada o bien picada y más trozos blandos para comer solo.',
  'infoRoutineSub2Day1': 'Al despertar: leche materna o fórmula',
  'infoRoutineSub2Day2': 'Media mañana: papaya en tiras',
  'infoRoutineSub2Day3':
      'Comida: arroz, alubias, pollo deshebrado y zanahoria + un trozo de naranja',
  'infoRoutineSub2Day4': 'Merienda: pera madura en tiras',
  'infoRoutineSub2Day5': 'Cena: polenta blanda con carne y brócoli',
  'infoRoutineSub2Day6': 'Antes de dormir: leche materna o fórmula',
  'infoRoutineSub3Title': '9 a 11 meses',
  'infoRoutineSub3Item1':
      'Las mismas 4 comidas. Comida picada con la textura de la familia; carnes deshebradas.',
  'infoRoutineSub3Item2':
      'Trocitos blandos para practicar la pinza y una cuchara para que lo intente solo.',
  'infoRoutineSub3Day1': 'Al despertar: leche materna o fórmula',
  'infoRoutineSub3Day2': 'Media mañana: plátano con avena',
  'infoRoutineSub3Day3': 'Comida: arroz, lentejas, trocitos de carne con verduras + mandarina',
  'infoRoutineSub3Day4': 'Merienda: sandía sin pepitas en tiras',
  'infoRoutineSub3Day5': 'Cena: pasta con tomate, pollo y calabacín',
  'infoRoutineSub3Day6': 'Antes de dormir: leche materna o fórmula',
  'infoRoutineSub4Title': '1 a 2 años',
  'infoRoutineSub4Item1': 'Desayuno, media mañana, comida, merienda y cena, además de la leche.',
  'infoRoutineSub4Item2':
      'Desayuno y merienda: fruta, o un cereal (pan casero, avena, cuscús de maíz), o un tubérculo (yuca, boniato, ñame).',
  'infoRoutineSub4Item3':
      'Come la comida de la familia en trozos más grandes. Su ración sale de la olla antes de echar la sal.',
  'infoRoutineSub4Day1': 'Desayuno: leche y cuscús de maíz con huevo',
  'infoRoutineSub4Day2': 'Media mañana: guayaba',
  'infoRoutineSub4Day3': 'Comida: arroz, alubias, carne guisada, verdura salteada + naranja',
  'infoRoutineSub4Day4': 'Merienda: boniato cocido y leche',
  'infoRoutineSub4Day5': 'Cena: arroz con pollo y verduras',
  'infoRoutineSub4Day6': 'Antes de dormir: leche',
  'infoRoutineFooter':
      'Los horarios son flexibles: lo importante es tener rutina, con intervalos entre comidas y sin picoteo.',
  'infoPlateTitle': 'Cómo montar el plato de la comida y la cena',
  'infoPlateIntro': 'La fórmula de la guía alimentaria de Brasil, en cada comida principal:',
  'infoPlateItem1': '1 cereal o tubérculo: arroz, maíz, pasta, patata, yuca, ñame, arracacha',
  'infoPlateItem2': '1 legumbre: alubias, lentejas, garbanzos, guisantes secos',
  'infoPlateItem3': '1 o más verduras y hortalizas',
  'infoPlateItem4': '1 carne o huevo: ternera, pollo, pescado, cerdo, hígado o huevo bien cocido',
  'infoPlateItem5': 'Un trocito de fruta con la comida ayuda a absorber el hierro',
  'infoPlateItem6':
      'Alimentos separados en el plato para que el bebé conozca cada sabor y color; humedece con el caldo de cocción',
  'infoPlateItem7':
      'Condimenta con ajo, cebolla, hierbas y especias; nada de pastillas de caldo ni sazonadores industriales',
  'infoIronSuppTitle': 'Hierro y vitaminas: lo que conviene saber',
  'infoIronSuppIntro':
      'Hacia los 6 meses se agotan las reservas de hierro del bebé y la anemia es frecuente a esta edad.',
  'infoIronSuppItem1':
      'Ofrece una fuente de hierro en cada comida y cena: carne roja, contramuslo de pollo, pescado, huevo, alubias, lentejas, garbanzos.',
  'infoIronSuppItem2':
      'El hígado es campeón en hierro pero tiene mucha vitamina A: poca cantidad, 1 o 2 veces por semana.',
  'infoIronSuppItem3':
      'Añade vitamina C en la misma comida: naranja, guayaba, mandarina, kiwi, tomate.',
  'infoIronSuppItem4':
      'El exceso de leche de vaca, el café, el mate, el té negro y los refrescos de cola dificultan la absorción del hierro.',
  'infoIronSuppItem5':
      'Hierro en gotas: la Sociedad Brasileña de Pediatría y el Ministerio de Salud recomiendan hierro preventivo, en general de los 6 a los 24 meses (desde los 3 meses si hay factores de riesgo; antes en prematuros). La dosis la decide el pediatra.',
  'infoIronSuppItem6':
      'Vitamina D: la Academia Americana de Pediatría y la SBP recomiendan 400 UI al día el primer año (600 UI después). Confírmalo con el pediatra.',
  'infoIronSuppItem7':
      'El hierro en gotas puede oscurecer las heces y manchar los dientes: dalo con un poco de agua y limpia la boca después.',
  'infoIronSuppFooter': 'Nunca des suplementos sin indicación del pediatra.',
  'infoPoopTitle': 'Cambios en las heces y estreñimiento',
  'infoPoopIntro': 'Cuando empieza la comida, las heces cambian. Casi siempre es normal.',
  'infoPoopItem1':
      'Normal: heces más firmes y con más olor, de color variado por la comida (naranja de la zanahoria, rojo de la remolacha, verde de las hojas) y con trocitos enteros de alubias, maíz o piel de tomate.',
  'infoPoopItem2':
      'Hacer fuerza, poner caras o ponerse rojo al hacer caca es habitual y no significa estreñimiento si las heces salen blandas.',
  'infoPoopItem3':
      'Estreñimiento: heces duras, en bolitas, que duelen al salir, o muchas menos veces de lo habitual en tu bebé.',
  'infoPoopItem4':
      'Lo que ayuda: agua en vaso varias veces al día, entre comidas; frutas como papaya, ciruelas, pera y kiwi; legumbres, verduras, hortalizas y avena.',
  'infoPoopItem5':
      'Mejor la fruta entera que el zumo: el zumo colado pierde la fibra que ayuda al intestino.',
  'infoPoopItem6':
      'Consulta al pediatra si hay sangre en las heces, llanto intenso, barriga muy hinchada, vómitos, más de 10 minutos de esfuerzo sin éxito o si no mejora con la alimentación.',
  'infoStorageTitle': 'Guardar, congelar y recalentar',
  'infoStorageIntro':
      'Cocinar una vez y guardar porciones ahorra tiempo, siempre con estos cuidados:',
  'infoStorageItem1':
      'No dejes la comida enfriándose sobre el fuego: guárdala en la nevera en 1-2 horas como máximo, en recipientes tapados.',
  'infoStorageItem2': 'Nevera: consúmela en 2 días como máximo. Pescado cocido y arroz, en 1 día.',
  'infoStorageItem3':
      'Congelador de una nevera de una puerta: hasta 10 días. Congelador independiente: hasta 30 días. Congela en cubiteras o tarritos con la fecha.',
  'infoStorageItem4':
      'Descongela en la nevera o con la función de descongelar del microondas, nunca en la encimera. Úsala en 24 horas y nunca la vuelvas a congelar.',
  'infoStorageItem5':
      'Recalienta hasta que humee por igual, remueve bien (el microondas deja puntos muy calientes), deja templar y prueba la temperatura. Recalienta solo una vez.',
  'infoStorageItem6':
      'Lo que sobra en el plato del bebé se tira, aunque no lo haya tocado: no lo guardes para la siguiente comida.',
  'infoStorageItem7':
      'Leche materna extraída: hasta 12 horas en la balda superior de la nevera (nunca en la puerta) y hasta 15 días en el congelador.',
  'infoLabelsTitle': 'Etiquetas: parece para bebés y no lo es',
  'infoLabelsIntro':
      'Hasta los 2 años, nada de azúcar ni ultraprocesados. Muchos productos para niños son justamente eso.',
  'infoLabelsItem1':
      'Lee la lista de ingredientes: 5 o más ingredientes, con nombres que no usas en casa, indican un ultraprocesado.',
  'infoLabelsItem2':
      'El azúcar se esconde con otros nombres: maltodextrina, dextrosa, jarabe de maíz, jarabe de malta, azúcar invertido.',
  'infoLabelsItem3':
      'Tampoco edulcorantes: aspartamo, sucralosa, ciclamato, acesulfamo, estevia, xilitol y sorbitol no se recomiendan en niños.',
  'infoLabelsItem4':
      'Parece leche pero no lo es: yogur de sabores, petit suisse, bebidas lácteas, batidos de cacao, leches fermentadas y preparados lácteos en polvo.',
  'infoLabelsItem5':
      'Galletas, harinas instantáneas azucaradas para papilla, gelatina de sabores, zumo de brick, snacks de bolsa, nuggets, salchichas y fideos instantáneos quedan fuera hasta los 2 años.',
  'infoLabelsItem6':
      'Los potitos no son necesarios: la comida casera, aplastada o en trozos, es más nutritiva y enseña el sabor real de los alimentos.',
  'infoRoutineChangesTitle': 'Guardería, salidas y días de enfermedad',
  'infoRoutineChangesSub1Title': 'Guardería y cuidadores',
  'infoRoutineChangesSub1Item1':
      'Cuenta al personal qué come ya el bebé, cómo (BLW, cuchara o ambos) y sus alergias. Si tiene alergias, lleva un informe médico.',
  'infoRoutineChangesSub1Item2':
      'Pide el menú: tienes derecho a conocerlo. Las galletas, el cacao azucarado y otras bebidas dulces no deberían estar en él.',
  'infoRoutineChangesSub1Item3':
      'Al volver a casa no hace falta repetir la comida: mira qué aceptó, a qué hora comió y cuánta hambre tiene.',
  'infoRoutineChangesSub2Title': 'Salidas, fiestas y restaurantes',
  'infoRoutineChangesSub2Item1':
      'Lleva de casa una fruta o un tentempié que le guste: evita dulces y snacks.',
  'infoRoutineChangesSub2Item2':
      'En el restaurante, elige platos sencillos (arroz, legumbres, verduras, carne a la plancha), pide sin sal si es posible y corta según la edad.',
  'infoRoutineChangesSub2Item3':
      'Incluso fuera de casa: bebé sentado, un adulto mirando y nunca comiendo en el coche o en la silla de paseo.',
  'infoRoutineChangesSub3Title': 'Cuando el bebé está enfermo',
  'infoRoutineChangesSub3Item1':
      'Es normal que coma menos. Ofrece el pecho más a menudo y raciones pequeñas con más frecuencia, con la textura que prefiera.',
  'infoRoutineChangesSub3Item2':
      'Con fiebre, vómitos o diarrea, ofrece más agua entre comidas. No hace falta quitar ningún alimento natural del menú.',
  'infoRoutineChangesSub3Item3':
      'En la recuperación vuelve el apetito, a veces mayor: aumenta las raciones.',
  'infoRoutineChangesSub3Item4':
      'Busca atención si rechaza los líquidos, moja pocos pañales, está muy decaído o le cuesta respirar.',
  'food_acerola': 'Acerola',
  'prep_acerola':
      'Quita las semillas y ofrece solo la pulpa, aplastada o mezclada con yogur natural, papilla u otra fruta aplastada. Nunca entera: es pequeña, redonda y tiene semillas. Ideal con la comida, porque su vitamina C ayuda a absorber el hierro.',
  'safety_acerola':
      'La acerola entera es como una uva y además tiene semillas: alto riesgo de atragantamiento.',
  'food_acai': 'Açaí (pulpa pura)',
  'prep_acai':
      'Usa pulpa pura, sin azúcar y pasteurizada, mezclada con yogur natural, papilla o plátano aplastado. Los bols de açaí de cafetería llevan jarabe de guaraná, azúcar, granola y leche condensada: no son para bebés.',
  'safety_acai':
      'Compra pulpa pasteurizada o escaldada de origen fiable: el açaí mal procesado ha transmitido la enfermedad de Chagas. La baya entera tiene hueso: nunca la ofrezcas.',
  'food_pescada': 'Merluza / Pescadilla',
  'prep_pescada':
      'Cuécela al vapor, al horno o guisada hasta que esté opaca y se desmigue fácil. De 6 a 9 meses: lascas grandes o aplastada con caldo. Desde los 9 meses: lascas pequeñas. Revisa cada lasca con los dedos para quitar las espinas.',
  'safety_pescada': 'Espinas finas: revisa cada lasca antes de servir.',
  'allergen_pescada':
      'El pescado es un alérgeno frecuente. La primera vez, ofrécelo solo, en poca cantidad, y observa 2 horas. La merluza y la pescadilla tienen poco mercurio y pueden servirse unas 2 veces por semana.',
  'food_alface': 'Lechuga y hojas crudas',
  'prep_alface':
      'De 6 a 9 meses: ofrece el nervio grande de la hoja para morder, o la hoja cocida y picada muy fina mezclada en la comida. Desde los 9 meses: ensalada picada muy fina con aceite, y agua en un vaso cerca. Lava y desinfecta bien las hojas.',
  'safety_alface':
      'Los trocitos de hoja cruda se pegan al paladar y pueden aspirarse: pícalos muy finos u ofrece el nervio grande.',
  'food_ervas_frescas': 'Hierbas frescas (perejil, cebollino, cilantro, albahaca)',
  'prep_ervas_frescas':
      'Pícalas muy finas y mézclalas en la comida hecha, o cuécelas con ella. Las hierbas, el ajo y la cebolla dan sabor sin sal.',
  'safety_ervas_frescas': 'Siempre picadas, nunca ramitas enteras.',
  'food_suco_fruta': 'Zumo de fruta',
  'prep_suco_fruta':
      'Antes del año, no lo ofrezcas, ni natural: da la fruta. Después del año, mejor la fruta entera; si das zumo, natural, sin azúcar, en vaso y con una comida, como mucho 120 ml al día. Zumos de brick, néctares y refrescos en polvo: nunca antes de los 2 años.',
  'safety_suco_fruta':
      'El zumo tiene el azúcar de la fruta sin la fibra: favorece las caries y quita el apetito.',
  'food_iogurte_com_sabor': 'Yogur de sabores, petit suisse y bebidas lácteas',
  'prep_iogurte_com_sabor':
      'Hasta los 2 años, cámbialos por yogur natural entero sin azúcar con fruta aplastada. Estos productos llevan azúcar, colorantes y aromas, incluso los que se venden como \'infantiles\'.',
  'safety_iogurte_com_sabor':
      'Ultraprocesado con azúcar: la guía alimentaria de Brasil recomienda evitarlo hasta los 2 años.',
  'allergen_iogurte_com_sabor': 'Derivado de la leche de vaca (alérgeno).',
  'food_biscoito_industrializado': 'Galletas de paquete (María, saladas, rosquillas)',
  'prep_biscoito_industrializado':
      'Hasta los 2 años, mejor tentempiés de verdad: fruta, pan casero, cuscús de maíz, boniato o yuca. Las galletas de paquete llevan azúcar, sal, grasa y aditivos, incluso las \'sencillas\'.',
  'safety_biscoito_industrializado':
      'Las galletas duras se rompen en migas secas y cortantes: riesgo de atragantamiento para bebés.',
  'allergen_biscoito_industrializado':
      'Contiene trigo (gluten) y a menudo leche, huevo o soja: lee la etiqueta.',
  'food_pao_de_queijo': 'Pan de queso brasileño',
  'prep_pao_de_queijo':
      'El pan de queso listo para hornear (congelado de supermercado) es ultraprocesado: el Ministerio de Salud de Brasil recomienda no ofrecerlo antes de los 2 años. El casero, con poca sal, puede entrar después del año, de vez en cuando: templado y no caliente, en tiras finas, un trozo cada vez, con agua en un vaso cerca.',
  'safety_pao_de_queijo':
      'La masa elástica y pegajosa puede apelmazarse en la boca: tiras finas, un trozo cada vez, bebé sentado.',
  'allergen_pao_de_queijo': 'Contiene leche (queso) y huevo.',
  'food_cafe_cha': 'Café, mate e infusiones',
  'prep_cafe_cha':
      'El café, el mate, el té negro y el té verde llevan cafeína y dificultan la absorción de hierro y calcio: nada hasta los 2 años, ni \'un poquito\' en el café con leche. Las infusiones de hierbas (manzanilla, melisa, menta) se pueden desde los 6 meses, sin azúcar ni miel, siempre que no sustituyan al agua, la leche o las comidas.',
  'safety_cafe_cha':
      'El café con leche no es bebida infantil: la guía alimentaria de Brasil lo desaconseja antes de los 2 años.',
  // One-tap feature poll + "Sugerir uma ideia" (card #375, 08/12/2026)
  'feature_poll.title': '¿Qué quieres ver primero?',
  'feature_poll.subtitle': 'Un toque responde. Quien la usa decide lo que viene después.',
  'feature_poll.other': 'Otra cosa…',
  'feature_poll.close': 'Cerrar',
  'feature_poll.thanks_title': '¡Recibido, gracias!',
  'feature_poll.thanks_body': 'Tu respuesta cuenta para la próxima versión.',
  'suggest_idea.row': 'Sugerir una idea',
  'suggest_idea.title': 'Ayúdanos a decidir lo que viene',
  'suggest_idea.subtitle': 'Leemos cada sugerencia. Las mejores llegan en las próximas versiones.',
  'suggest_idea.placeholder': 'Cuéntanos qué marcaría la diferencia en tu día a día',
  'suggest_idea.send': 'Enviar idea',
  'suggest_idea.cancel': 'Cancelar',
  'suggest_idea.success_body': 'Tu idea ya está en la lista. Si llega a una versión, te enterarás aquí en la app.',
  'suggest_idea.error': 'No se pudo enviar ahora. Tu texto sigue aquí.',
  'feature_poll.more': 'Más',
  'feature_poll.option.weekly_menu': 'Menú semanal por edad',
  'feature_poll.option.allergies': 'Alergias',
  'feature_poll.option.more_recipes': 'Más recetas',
};
