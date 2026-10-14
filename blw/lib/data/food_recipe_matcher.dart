import '../models/food.dart';
import 'recipes_data.dart';

// MARK: - Food -> recipe matching

/// Recipe ids whose PT ingredients mention [food]. Matching is accent-free
/// and on whole words (an optional plural "s"/"es" is accepted), so "maçã"
/// never hits "macarrão" and "ovo" hits "2 ovos". Each food can exclude
/// longer names that contain its keyword ("batata" vs "batata-doce").
/// Foods to delay or avoid never point to recipes.
List<String> relatedRecipeIds(Food food, {List<Recipe> recipes = allRecipes}) {
  if (food.isRestricted) return const [];
  final keywords =
      _foodKeywords[food.id] ?? _Keywords([normalizeFoodText(food.name)]);
  final patterns = keywords.words.map(_wordPattern).toList();
  final excluded = keywords.exclude.map(_wordPattern).toList();

  bool mentions(String ingredient) {
    var text = normalizeFoodText(ingredient);
    for (final pattern in excluded) {
      text = text.replaceAll(pattern, ' | ');
    }
    return patterns.any((pattern) => pattern.hasMatch(text));
  }

  return [
    for (final recipe in recipes)
      if (recipe.ingredients.any(mentions)) recipe.id,
  ];
}

/// Lowercase, without diacritics, hyphens as spaces, single spaces.
String normalizeFoodText(String text) {
  final buffer = StringBuffer();
  for (final rune in text.toLowerCase().runes) {
    final char = String.fromCharCode(rune);
    buffer.write(_plainLetters[char] ?? char);
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

RegExp _wordPattern(String word) => RegExp(
  '(?<![a-z0-9])${RegExp.escape(normalizeFoodText(word))}(?:s|es)?(?![a-z0-9])',
);

const Map<String, String> _plainLetters = {
  'à': 'a',
  'á': 'a',
  'â': 'a',
  'ã': 'a',
  'ä': 'a',
  'ç': 'c',
  'è': 'e',
  'é': 'e',
  'ê': 'e',
  'ë': 'e',
  'ì': 'i',
  'í': 'i',
  'î': 'i',
  'ï': 'i',
  'ñ': 'n',
  'ò': 'o',
  'ó': 'o',
  'ô': 'o',
  'õ': 'o',
  'ö': 'o',
  'ù': 'u',
  'ú': 'u',
  'û': 'u',
  'ü': 'u',
  '-': ' ',
  '‐': ' ',
};

class _Keywords {
  final List<String> words;
  final List<String> exclude;

  const _Keywords(this.words, {this.exclude = const []});
}

// MARK: - Keywords (PT, written already normalized)

const Map<String, _Keywords> _foodKeywords = {
  'banana': _Keywords(['banana'], exclude: ['banana da terra']),
  'abacate': _Keywords(['abacate']),
  'manga': _Keywords(['manga']),
  'pera': _Keywords(['pera']),
  'mamao': _Keywords(['mamao']),
  'melao': _Keywords(['melao']),
  'melancia': _Keywords(['melancia']),
  'maca': _Keywords(['maca']),
  'morango': _Keywords(['morango']),
  'kiwi': _Keywords(['kiwi']),
  'laranja': _Keywords(['laranja']),
  'batata_doce': _Keywords(['batata doce']),
  'cenoura': _Keywords(['cenoura']),
  'abobora': _Keywords(['abobora']),
  'chuchu': _Keywords(['chuchu']),
  'brocolis': _Keywords(['brocolis']),
  'couve_flor': _Keywords(['couve flor']),
  'abobrinha': _Keywords(['abobrinha']),
  'vagem': _Keywords(['vagem']),
  'beterraba': _Keywords(['beterraba']),
  'inhame': _Keywords(['inhame']),
  'tomate': _Keywords(['tomate']),
  'pepino': _Keywords(['pepino']),
  'frango': _Keywords(['frango', 'sobrecoxa']),
  'carne_bovina': _Keywords(
    ['carne', 'patinho', 'acem', 'musculo'],
    exclude: ['carne suina', 'carne de porco'],
  ),
  'gema_ovo': _Keywords(['gema']),
  'peixe': _Keywords(
    ['peixe', 'tilapia', 'merluza', 'pescada', 'salmao', 'sardinha', 'atum'],
    exclude: ['peixe espada'],
  ),
  'feijao': _Keywords(['feijao']),
  'lentilha': _Keywords(['lentilha']),
  'grao_de_bico': _Keywords(['grao de bico']),
  'ovo_inteiro': _Keywords(['ovo'], exclude: ['ovo de codorna']),
  'camarao': _Keywords(['camarao']),
  'arroz': _Keywords(['arroz']),
  'aveia': _Keywords(['aveia']),
  'macarrao': _Keywords(['macarrao', 'penne', 'fusilli', 'espaguete']),
  'pao': _Keywords(['pao', 'torrada'], exclude: ['pao de queijo']),
  'quinoa': _Keywords(['quinoa']),
  'iogurte_natural': _Keywords(['iogurte'], exclude: ['iogurte grego']),
  'queijo': _Keywords(
    ['queijo', 'mucarela', 'mussarela', 'parmesao'],
    exclude: ['pao de queijo'],
  ),
  'leite_vaca': _Keywords(
    ['leite'],
    exclude: ['leite materno', 'leite de coco'],
  ),
  'uva': _Keywords(['uva'], exclude: ['uva passa']),
  'pessego': _Keywords(['pessego']),
  'ameixa': _Keywords(['ameixa']),
  'abacaxi': _Keywords(['abacaxi']),
  'coco': _Keywords(['coco']),
  'mirtilo': _Keywords(['mirtilo']),
  'framboesa': _Keywords(['framboesa']),
  'amora': _Keywords(['amora']),
  'cereja': _Keywords(['cereja']),
  'tangerina': _Keywords(['tangerina', 'mexerica', 'bergamota']),
  'goiaba': _Keywords(['goiaba']),
  'caqui': _Keywords(['caqui']),
  'damasco': _Keywords(['damasco']),
  'banana_da_terra': _Keywords(['banana da terra']),
  'maracuja': _Keywords(['maracuja']),
  'batata': _Keywords(['batata'], exclude: ['batata doce']),
  'espinafre': _Keywords(['espinafre']),
  'couve': _Keywords(['couve'], exclude: ['couve flor', 'couve de bruxelas']),
  'ervilha': _Keywords(['ervilha'], exclude: ['ervilha torta']),
  'milho': _Keywords(['milho', 'fuba']),
  'pimentao': _Keywords(['pimentao']),
  'berinjela': _Keywords(['berinjela']),
  'quiabo': _Keywords(['quiabo']),
  'repolho': _Keywords(['repolho']),
  'cebola': _Keywords(['cebola']),
  'alho': _Keywords(['alho']),
  'cogumelo': _Keywords(['cogumelo']),
  'mandioca': _Keywords(['mandioca', 'aipim', 'macaxeira']),
  'couve_bruxelas': _Keywords(['couve de bruxelas']),
  'mandioquinha': _Keywords(['mandioquinha', 'baroa']),
  'carne_suina': _Keywords([
    'carne suina',
    'carne de porco',
    'lombo',
    'pernil',
  ]),
  'peru': _Keywords(['peru']),
  'cordeiro': _Keywords(['cordeiro']),
  'figado': _Keywords(['figado']),
  'tilapia': _Keywords(['tilapia']),
  'salmao': _Keywords(['salmao']),
  'sardinha': _Keywords(['sardinha']),
  'atum': _Keywords(['atum']),
  'tofu': _Keywords(['tofu']),
  'edamame': _Keywords(['edamame']),
  'amendoim': _Keywords(['amendoim']),
  'castanha_caju': _Keywords(['castanha de caju']),
  'amendoa': _Keywords(['amendoa']),
  'nozes': _Keywords(['nozes', 'noz']),
  'gergelim': _Keywords(['gergelim', 'tahine']),
  'arroz_integral': _Keywords(['arroz integral']),
  'polenta': _Keywords(['polenta', 'fuba']),
  'cuscuz': _Keywords(['cuscuz', 'flocao']),
  'tapioca': _Keywords(['tapioca']),
  'cevada': _Keywords(['cevada']),
  'bulgur': _Keywords(['bulgur']),
  'centeio': _Keywords(['centeio']),
  'chia': _Keywords(['chia']),
  'linhaca': _Keywords(['linhaca']),
  'pao_integral': _Keywords(['pao integral']),
  'queijo_cottage': _Keywords(['cottage']),
  'ricota': _Keywords(['ricota']),
  'kefir': _Keywords(['kefir']),
  'manteiga': _Keywords(['manteiga'], exclude: ['manteiga de amendoim']),
  'cream_cheese': _Keywords(['cream cheese']),
  'nectarina': _Keywords(['nectarina']),
  'figo': _Keywords(['figo']),
  'lichia': _Keywords(['lichia']),
  'graviola': _Keywords(['graviola']),
  'nabo': _Keywords(['nabo']),
  'rabanete': _Keywords(['rabanete']),
  'acelga': _Keywords(['acelga']),
  'aspargo': _Keywords(['aspargo']),
  'funcho': _Keywords(['funcho', 'erva doce']),
  'ervilha_torta': _Keywords(['ervilha torta']),
  'ovo_codorna': _Keywords(['ovo de codorna', 'codorna']),
  'carne_moida': _Keywords(['carne moida']),
  'castanha_para': _Keywords(['castanha do para']),
  'pistache': _Keywords(['pistache']),
  'macadamia': _Keywords(['macadamia']),
  'painco': _Keywords(['painco']),
  'trigo_sarraceno': _Keywords(['trigo sarraceno']),
  'pao_sirio': _Keywords(['pao sirio']),
  'iogurte_grego': _Keywords(['iogurte grego']),
  'queijo_fresco': _Keywords(['minas frescal', 'queijo fresco']),
  'uva_passa': _Keywords(['uva passa']),
  'azeitona': _Keywords(['azeitona']),
  'jabuticaba': _Keywords(['jabuticaba']),
  'roma': _Keywords(['roma']),
  'aipo': _Keywords(['aipo', 'salsao']),
  'acerola': _Keywords(['acerola']),
  'acai': _Keywords(['acai']),
  'pescada': _Keywords(['pescada', 'merluza']),
  'alface': _Keywords(['alface', 'rucula', 'agriao']),
  'ervas_frescas': _Keywords([
    'ervas',
    'salsinha',
    'cebolinha',
    'coentro',
    'manjericao',
    'cheiro verde',
    'hortela',
  ]),
  'pao_de_queijo': _Keywords(['pao de queijo']),
};
