import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../../utils/app_assets.dart';
import '../../utils/app_style.dart';

class Onborading extends StatelessWidget {
  final introKey = GlobalKey<IntroductionScreenState>();

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: sizeHeight * 0.04,
          horizontal: sizeWidth * 0.04,
        ),
        child: IntroductionScreen(
          key: introKey,
          pages: [
            PageViewModel(
              titleWidget: Image.asset(
                AppAssets.logo,
                width: sizeWidth * 0.4,
                height: sizeHeight * 0.05,
              ),

              bodyWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    AppAssets.onbordingOne,
                    height: sizeHeight * 0.41,
                  ),
                  SizedBox(height: sizeHeight * 0.04),
                  Text(
                    "introductionScreen.onboardOneTextOne",
                    style: AppStyle.bold20primary,
                  ).tr(),
                  SizedBox(height: sizeHeight * 0.04),
                  Text(
                    "introductionScreen.onboardOneTextTow",
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ).tr(),
                ],
              ),
            ),
            PageViewModel(
              titleWidget: Image.asset(
                AppAssets.logo,
                width: sizeWidth * 0.4,
                height: sizeHeight * 0.05,
              ),

              bodyWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    AppAssets.onbordingTow,
                    height: sizeHeight * 0.41,
                  ),
                  SizedBox(height: sizeHeight * 0.04),
                  Text(
                    "introductionScreen.onboardTowTextOne",
                    style: AppStyle.bold20primary,
                  ).tr(),
                  SizedBox(height: sizeHeight * 0.04),
                  Text(
                    "introductionScreen.onboardTowTextTow",
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ).tr(),
                ],
              ),
            ),
            PageViewModel(
              titleWidget: Image.asset(
                AppAssets.logo,
                width: sizeWidth * 0.4,
                height: sizeHeight * 0.05,
              ),

              bodyWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    AppAssets.onbordingTree,
                    height: sizeHeight * 0.41,
                  ),
                  SizedBox(height: sizeHeight * 0.04),
                  Text(
                    "introductionScreen.onboardTreeTextOne",
                    style: AppStyle.bold20primary,
                  ).tr(),
                  SizedBox(height: sizeHeight * 0.02),
                  Text(
                    "introductionScreen.onboardTreeTextTow",
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ).tr(),
                ],
              ),
            ),
          ],
          dotsDecorator: DotsDecorator(
            size: Size.square(7),
            activeColor: AppColors.primaryLight,
            activeSize: Size(20, 8),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(36),
            ),
            color: Theme.of(context).highlightColor,
          ),
          showBackButton: true,
          done: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.02,
              horizontal: sizeWidth * 0.01,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryLight),
              borderRadius: BorderRadiusGeometry.circular(25),
            ),
            child: Icon(
              Icons.arrow_forward_outlined,
              color: AppColors.primaryLight,
              size: 20,
            ),
          ),
          onDone: () {
            Navigator.pushNamed(context, AppRoute.loginRoute);
          },
          showNextButton: true,
          next: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.02,
              horizontal: sizeWidth * 0.01,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryLight),
              borderRadius: BorderRadiusGeometry.circular(25),
            ),
            child: Icon(
              Icons.arrow_forward_outlined,
              color: AppColors.primaryLight,
              size: 20,
            ),
          ),
          back: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.02,
              horizontal: sizeWidth * 0.01,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryLight),
              borderRadius: BorderRadiusGeometry.circular(25),
            ),
            child: Icon(
              Icons.arrow_back,
              color: AppColors.primaryLight,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
