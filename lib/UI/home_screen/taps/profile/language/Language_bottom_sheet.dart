import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';

class LanguageBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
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
              context.setLocale(Locale('en'));
            },
            child: context.locale.toString() == 'en'
                ? getSelected(language: "english".tr())
                : getUnSelected(language: "english".tr(), context: context),
          ),
          SizedBox(height: sizeHeight * 0.02),
          InkWell(
            onTap: () {
              context.setLocale(Locale('ar'));
            },
            child: context.locale.toString() == 'ar'
                ? getSelected(language: "arabic".tr())
                : getUnSelected(language: "arabic".tr(), context: context),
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
