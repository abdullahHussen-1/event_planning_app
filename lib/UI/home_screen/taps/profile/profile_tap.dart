import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/taps/profile/language/Language_bottom_sheet.dart';
import 'package:event_planning_app/UI/home_screen/taps/profile/theme/theme_bottom_sheet.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/app_provider_theme.dart';
import '../../../../provider/user_provider.dart';
import '../../../../utils/dialog_utils.dart';

class ProfileTap extends StatefulWidget {
  @override
  State<ProfileTap> createState() => _ProfileTapState();
}

class _ProfileTapState extends State<ProfileTap> {
  late var userProvider;

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var themeMode = Provider.of<AppProviderTheme>(context);
    userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primaryLight,
        toolbarHeight: sizeHeight * 0.18,
        title: Row(
          children: [
            Image.asset(
              AppAssets.routeImage,
              width: sizeWidth * 0.31,
              height: sizeHeight * 0.14,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userProvider.user!.name,
                    style: AppStyle.bold24white,
                    overflow: TextOverflow.visible,
                    softWrap: true,
                  ),
                  SizedBox(height: sizeHeight * 0.01),
                  Text(
                    userProvider.user!.email,
                    style: AppStyle.medium16white,
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                ],
              ),
            ),
            SizedBox(height: sizeHeight * 0.03),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.only(
            bottomLeft: context.locale.languageCode == 'en'
                ? Radius.circular(80)
                : Radius.zero,
            bottomRight: context.locale.languageCode == 'ar'
                ? Radius.circular(80)
                : Radius.zero,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizeWidth * 0.04,
          vertical: sizeHeight * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'language',
              style: Theme.of(context).textTheme.headlineLarge,
            ).tr(),
            InkWell(
              onTap: () {
                showLanguageBottomSheet(context: context);
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: sizeHeight * 0.02),
                padding: EdgeInsets.symmetric(
                  horizontal: sizeWidth * 0.04,
                  vertical: sizeHeight * 0.02,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primaryLight, width: 2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.locale.toString() == 'en'
                          ? "english".tr()
                          : "arabic".tr(),
                      style: AppStyle.bold20primary,
                    ).tr(),
                    Icon(
                      Icons.arrow_drop_down,
                      color: AppColors.primaryLight,
                      size: 35,
                    ),
                  ],
                ),
              ),
            ),
            //SizedBox(height: sizeHeight * 0.02),
            Text(
              'theme',
              style: Theme.of(context).textTheme.headlineLarge,
            ).tr(),
            InkWell(
              onTap: () {
                showThemeBottomSheet(context: context);
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: sizeHeight * 0.02),
                padding: EdgeInsets.symmetric(
                  horizontal: sizeWidth * 0.04,
                  vertical: sizeHeight * 0.02,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primaryLight, width: 2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      themeMode.mode == ThemeMode.light
                          ? "light".tr()
                          : "dark".tr(),
                      style: AppStyle.bold20primary,
                    ).tr(),
                    Icon(
                      Icons.arrow_drop_down,
                      color: AppColors.primaryLight,
                      size: 35,
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redColor,
                padding: EdgeInsets.symmetric(
                  horizontal: sizeWidth * 0.04,
                  vertical: sizeHeight * 0.02,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
              ),

              onPressed: checkLogout,
              child: Row(
                children: [
                  Icon(Icons.logout, color: AppColors.whiteColor),
                  SizedBox(width: sizeWidth * 0.02),
                  Text('logout', style: AppStyle.regular20white).tr(),
                ],
              ),
            ),
            SizedBox(height: sizeHeight * 0.03),
          ],
        ),
      ),
    );
  }

  void showLanguageBottomSheet({required BuildContext context}) {
    showModalBottomSheet(
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }

  void showThemeBottomSheet({required BuildContext context}) {
    showModalBottomSheet(
      context: context,
      builder: (context) => ThemeBottomSheet(),
    );
  }

  void checkLogout() {
    DialogUtils.showLoading(context: context, text: "Logout...");
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoute.loginRoute,
        (route) => false,
      );
      // DialogUtils.hedLoading(context: context);
    });

    //DialogUtils.hedLoading(context: context);
  }
}
