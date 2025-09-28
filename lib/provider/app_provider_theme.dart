import 'package:event_planning_app/utils/shared_pres_helper/shared_pres_helper.dart';
import 'package:flutter/material.dart';

class AppProviderTheme extends ChangeNotifier {
  ThemeMode mode = ThemeMode.light;

  AppProviderTheme() {
    loadTheme();
  }

  bool get getTheme => mode == ThemeMode.light;

  void changeMode(ThemeMode newMode) {
    if (mode == newMode) {
      return;
    }
    mode = newMode;
    if (mode == ThemeMode.light) {
      SharedPreferencesHelper.setTheme(true);
    } else {
      SharedPreferencesHelper.setTheme(false);
    }
    notifyListeners();
  }

  void loadTheme() async {
    final check = await SharedPreferencesHelper.getTheme();
    mode = check ? ThemeMode.light : ThemeMode.dark;
  }
}
