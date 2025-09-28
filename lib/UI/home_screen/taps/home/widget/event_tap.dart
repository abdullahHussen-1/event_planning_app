import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';

class EventTap extends StatelessWidget {
  String text;
  IconData icon;
  bool isSelected;
  bool isCreate;

  EventTap({
    required this.text,
    required this.icon,
    required this.isSelected,
    this.isCreate = true,
  });

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: sizeWidth * 0.04,
        vertical: sizeHeight * 0.01,
      ),
      margin: EdgeInsetsGeometry.symmetric(
        horizontal: sizeWidth * 0.01,
        vertical: sizeHeight * 0.01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(46),
        border: Border.all(
          color: isCreate
              ? AppColors.primaryLight
              : Theme.of(context).focusColor,
          width: 2,
        ),
        color: isCreate
            ? isSelected
                  ? AppColors.primaryLight
                  : AppColors.transparentColor
            : isSelected
            ? Theme.of(context).focusColor
            : AppColors.transparentColor,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: isCreate
                ? isSelected
                      ? Theme.of(context).scaffoldBackgroundColor
                      : AppColors.primaryLight
                : isSelected
                ? Theme.of(context).hoverColor
                : AppColors.whiteColor,
          ),
          SizedBox(width: sizeWidth * 0.01),
          Text(
            text,
            style: isCreate
                ? isSelected
                      ? Theme.of(context).textTheme.bodyLarge
                      : AppStyle.medium16primary
                : isSelected
                ? Theme.of(context).textTheme.headlineMedium
                : AppStyle.medium16white,
          ),
        ],
      ),
    );
  }
}
