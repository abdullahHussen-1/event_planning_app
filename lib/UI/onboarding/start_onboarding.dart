import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/provider/app_provider_language.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';

import '../../provider/app_provider_theme.dart';

class StartOnboarding extends StatefulWidget {
  @override
  State<StartOnboarding> createState() => _StartOnboardingState();
}

class _StartOnboardingState extends State<StartOnboarding> {
  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var themeMode = Provider.of<AppProviderTheme>(context);
    var language = Provider.of<AppProviderLanguage>(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: sizeHeight * 0.04,
          horizontal: sizeWidth * 0.04,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              AppAssets.logo,
              width: sizeWidth * 0.4,
              height: sizeHeight * 0.05,
            ),
            Image.asset(
              AppAssets.logoOnboardingStart,
              height: sizeHeight * 0.42,
            ),
            SizedBox(height: sizeHeight * 0.03),
            Text("startOnboard.experience", style: AppStyle.bold20primary).tr(),
            SizedBox(height: sizeHeight * 0.03),
            Text(
              "startOnboard.choose",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ).tr(),
            SizedBox(height: sizeHeight * 0.03),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("language", style: AppStyle.regular20primaryLight).tr(),
                FlutterSwitch(
                  value: context.locale.languageCode == 'ar',
                  toggleSize: 40,
                  borderRadius: 50,
                  padding: 3,
                  activeToggleColor: AppColors.primaryLight,
                  inactiveToggleColor: AppColors.primaryLight,
                  inactiveIcon: Image.asset(AppAssets.lrFalse),
                  activeIcon: Image.asset(AppAssets.egTrue),
                  activeColor: AppColors.transparentColor,
                  inactiveColor: AppColors.transparentColor,
                  switchBorder: Border.all(
                    color: AppColors.primaryLight,
                    width: 2,
                  ),
                  onToggle: (val) {
                    if (val == true) {
                      context.setLocale(Locale('ar'));
                      language.checkLanguage('ar');
                    } else {
                      context.setLocale(Locale('en'));
                      language.checkLanguage('en');
                    }
                  },
                ),
              ],
            ),
            SizedBox(height: sizeHeight * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("theme", style: AppStyle.regular20primaryLight).tr(),
                FlutterSwitch(
                  value: themeMode.mode == ThemeMode.dark,
                  toggleSize: 40,
                  borderRadius: 50,
                  padding: 3,
                  activeToggleColor: AppColors.primaryLight,
                  inactiveToggleColor: AppColors.primaryLight,
                  inactiveIcon: Image.asset(AppAssets.sunMode),
                  activeIcon: Image.asset(
                    AppAssets.moonMode,
                    color: AppColors.primaryDark,
                  ),
                  activeColor: AppColors.transparentColor,
                  inactiveColor: AppColors.transparentColor,
                  switchBorder: Border.all(
                    color: AppColors.primaryLight,
                    width: 2,
                  ),
                  onToggle: (val) {
                    val
                        ? themeMode.changeMode(ThemeMode.dark)
                        : themeMode.changeMode(ThemeMode.light);
                  },
                ),
              ],
            ),
            InkWell(
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  AppRoute.onboardingRoute,
                );
              },
              child: Container(
                alignment: Alignment.center,
                margin: EdgeInsets.only(top: sizeHeight * 0.01),
                padding: EdgeInsets.symmetric(vertical: sizeHeight * 0.02),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
                child: Text(
                  "startOnboard.start",
                  style: AppStyle.regular20white,
                ).tr(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
