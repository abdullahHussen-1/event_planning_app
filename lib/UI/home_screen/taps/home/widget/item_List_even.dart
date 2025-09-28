import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class ItemListEven extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    return Container(
      height: sizeHeight * 0.3,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.book_club_birthdayLight),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.01,
              horizontal: sizeWidth * 0.02,
            ),
            padding: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.008,
              horizontal: sizeWidth * 0.04,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor,
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
            child: Column(
              children: [
                Text("21", style: AppStyle.bold20primary),
                Text("Nov", style: AppStyle.bold14primary),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.01,
              horizontal: sizeWidth * 0.02,
            ),
            padding: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.01,
              horizontal: sizeWidth * 0.04,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor,
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "This is a Birthday Party ",
                  style: Theme.of(
                    context,
                  ).textTheme.headlineLarge!.copyWith(fontSize: 14),
                ),
                Icon(AntDesign.heart_fill, color: AppColors.primaryLight),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
