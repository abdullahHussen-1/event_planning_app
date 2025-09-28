import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/provider/app_provider_theme.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var themeMode = Provider.of<AppProviderTheme>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: sizeWidth * 0.04,
        vertical: sizeHeight * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              themeMode.changeMode(ThemeMode.light);
            },
            child: themeMode.mode == ThemeMode.light
                ? getSelected(language: "light".tr())
                : getUnSelected(language: "light".tr(), context: context),
          ),
          SizedBox(height: sizeHeight * 0.02),
          InkWell(
            onTap: () {
              themeMode.changeMode(ThemeMode.dark);
            },
            child: themeMode.mode == ThemeMode.dark
                ? getSelected(language: "dark".tr())
                : getUnSelected(language: "dark".tr(), context: context),
          ),
        ],
      ),
    );
  }

  Widget getSelected({required String language}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(language, style: AppStyle.bold20primary).tr(),
        Icon(Icons.check, color: AppColors.primaryLight),
      ],
    );
  }

  Widget getUnSelected({
    required String language,
    required BuildContext context,
  }) {
    return Text(
      language,
      style: Theme.of(context).textTheme.headlineLarge,
    ).tr();
  }
}
