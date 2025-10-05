import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/firebase_options.dart';
import 'package:event_planning_app/provider/app_provider_language.dart';
import 'package:event_planning_app/provider/app_provider_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => AppProviderTheme()),
          ChangeNotifierProvider(create: (context) => AppProviderLanguage()),
        ],
        child: MyApp(),
      ),
    ),
  );
}
