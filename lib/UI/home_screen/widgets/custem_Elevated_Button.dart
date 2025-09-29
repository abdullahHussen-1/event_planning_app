import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';

class CustemElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  String text;
  var backGroundColor;
  bool checkIcon;

  Widget? child;

  CustemElevatedButton({
    this.onPressed,
    required this.text,
    this.backGroundColor = AppColors.primaryLight,
    this.checkIcon = false,

    this.child,
  });

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    return SizedBox(
      width: sizeWidth,
      child: checkIcon
          ? InkWell(
              onTap: onPressed,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primaryLight),
                ),
                padding: EdgeInsets.symmetric(vertical: sizeHeight * 0.012),
                margin: EdgeInsets.symmetric(vertical: sizeHeight * 0.01),
                child: child,
              ),
            )
          : ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: backGroundColor,
                padding: EdgeInsets.symmetric(vertical: sizeHeight * 0.02),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
              ),
              onPressed: onPressed,
              child: Text(text, style: AppStyle.medium20white),
            ),
    );
  }
}
