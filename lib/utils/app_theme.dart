import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    highlightColor: AppColors.blackText,
    primaryColor: AppColors.primaryLight,
    focusColor: AppColors.whiteColor,
    hoverColor: AppColors.primaryLight,
    dividerColor: AppColors.whiteColor,
    canvasColor: AppColors.grayColor,
    cardColor: AppColors.grayColor,
    hintColor: AppColors.whiteColor,

    scaffoldBackgroundColor: AppColors.backGroundLight,
    textTheme: TextTheme(
      headlineLarge: AppStyle.bold20black,
      headlineMedium: AppStyle.medium16primary,
      labelLarge: AppStyle.medium16gray,
      labelSmall: AppStyle.medium16black,
      bodyLarge: AppStyle.medium16white,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.backGroundLight,
    ),
  );
  static final ThemeData darkTheme = ThemeData(
    highlightColor: AppColors.whiteColor,
    primaryColor: AppColors.primaryDark,
    focusColor: AppColors.primaryLight,
    hoverColor: AppColors.whiteColor,
    dividerColor: AppColors.primaryDark,
    canvasColor: AppColors.primaryLight,
    cardColor: AppColors.whiteColor,
    hintColor: AppColors.blackText,
    scaffoldBackgroundColor: AppColors.primaryDark,
    textTheme: TextTheme(
      headlineLarge: AppStyle.bold20white,
      headlineMedium: AppStyle.medium16white,
      labelLarge: AppStyle.medium16white,
      labelSmall: AppStyle.medium16white,
      bodyLarge: AppStyle.medium16black,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.primaryDark,
    ),
  );
}
