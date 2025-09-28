import 'package:shared_preferences/shared_preferences.dart';

class SharedPresLanguage {
  static const String languageKey = 'language_key';

  static void setLanguage(bool newLanguage) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool checkLanguage = prefs.getBool(SharedPresLanguage.languageKey) ?? true;
    if (checkLanguage == newLanguage) {
      return;
    }
    prefs.setBool(SharedPresLanguage.languageKey, newLanguage);
  }

  static Future<bool> getLanguage() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool checkLanguage = prefs.getBool(SharedPresLanguage.languageKey) ?? true;
    return checkLanguage;
  }
}
