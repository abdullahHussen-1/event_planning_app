import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/add_event/add_event.dart';
import 'package:event_planning_app/UI/home_screen/event_details/edit_event.dart';
import 'package:event_planning_app/UI/home_screen/event_details/event_details.dart';
import 'package:event_planning_app/UI/home_screen/home.dart';
import 'package:event_planning_app/UI/home_screen/taps/profile/profile_tap.dart';
import 'package:event_planning_app/UI/login/login_screen/login_screen.dart';
import 'package:event_planning_app/UI/login/login_screen/register.dart';
import 'package:event_planning_app/UI/onboarding/onborading.dart';
import 'package:event_planning_app/UI/onboarding/start_onboarding.dart';
import 'package:event_planning_app/provider/app_provider_theme.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var themeMode = Provider.of<AppProviderTheme>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeMode.mode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: AppRoute.startOnboardingRoute,
      routes: {
        AppRoute.homeRoute: (context) => Home(),
        AppRoute.profileTapRoute: (context) => ProfileTap(),
        AppRoute.startOnboardingRoute: (context) => StartOnboarding(),
        AppRoute.onboardingRoute: (context) => Onborading(),
        AppRoute.loginRoute: (context) => LoginScreen(),
        AppRoute.registerRoute: (context) => Register(),
        AppRoute.addEventRoute: (context) => AddEvent(),
        AppRoute.detailsEventRoute: (context) => EventDetails(),
        AppRoute.editEventRoute: (context) => EditEvent(),
      },
      locale: context.locale,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
    );
  }
}

/*
     ///الطريقة العادية للترجمه
     localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,*/
