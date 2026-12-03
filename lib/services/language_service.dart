import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static String _lang = 'en';

  static String get lang => _lang;

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _lang = prefs.getString('lang') ?? 'en';
  }

  static Future<void> setLang(String lang) async {
    _lang = lang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', lang);
  }
}
