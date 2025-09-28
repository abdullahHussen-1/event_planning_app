import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static const String themeKey = 'them_key';

  static void setTheme(bool theme) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool startTheme = prefs.getBool(SharedPreferencesHelper.themeKey) ?? true;
    if (startTheme == theme) {
      return;
    }
    await prefs.setBool(SharedPreferencesHelper.themeKey, theme);
  }

  static Future<bool> getTheme() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool get = prefs.getBool(SharedPreferencesHelper.themeKey) ?? true;
    return get;
  }
}
