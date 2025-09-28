import 'package:event_planning_app/utils/shared_pres_helper/shared_pres_language.dart';
import 'package:flutter/material.dart';

class AppProviderLanguage extends ChangeNotifier {
  String languageEn = 'en';

  AppProviderLanguage() {
    loadLanguage();
  }

  bool get getLanguage => languageEn == 'en';

  void checkLanguage(String newLanguage) {
    if (languageEn == newLanguage) {
      return;
    }
    languageEn == newLanguage;
    if (languageEn == 'en') {
      SharedPresLanguage.setLanguage(true);
    } else {
      SharedPresLanguage.setLanguage(false);
    }
    notifyListeners();
  }

  Future<void> loadLanguage() async {
    final bool check = await SharedPresLanguage.getLanguage();
    languageEn = check ? 'en' : 'ar';
  }
}
