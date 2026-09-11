import 'package:shared_preferences/shared_preferences.dart';

class AppOpensService {
  static const String _appOpensKey = 'app_opens_count';

  static Future<int> incrementAndGetOpens() async {
    final prefs = await SharedPreferences.getInstance();
    final currentOpens = prefs.getInt(_appOpensKey) ?? 0;
    final newOpens = currentOpens + 1;
    await prefs.setInt(_appOpensKey, newOpens);
    return newOpens;
  }

  static Future<int> getOpensCount() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_appOpensKey) ?? 0;
  }

  // Purchase screen: from 11th open onwards
  static Future<bool> shouldShowPurchaseScreen() async {
    final opens = await getOpensCount();
    return opens >= 11;
  }
}
