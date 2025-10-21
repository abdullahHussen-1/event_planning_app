import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/model/event.dart';
import 'package:event_planning_app/provider/event_list_provider.dart';
import 'package:event_planning_app/provider/user_provider.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

class ItemListEven extends StatelessWidget {
  Event event;

  ItemListEven({required this.event});

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var eventProvider = Provider.of<EventListProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);

    return Container(
      height: sizeHeight * 0.3,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(event.eventImage),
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
              vertical: sizeHeight * 0.005,
              horizontal: sizeWidth * 0.03,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor,
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
            child: Column(
              children: [
                Text(
                  "${event.eventDateTime.day}",
                  style: AppStyle.bold20primary,
                ),
                Text(
                  DateFormat("MMM").format(event.eventDateTime),
                  style: AppStyle.bold14primary,
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(
              vertical: sizeHeight * 0.01,
              horizontal: sizeWidth * 0.02,
            ),
            padding: EdgeInsets.symmetric(horizontal: sizeWidth * 0.02),
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor,
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  event.title,
                  style: Theme.of(
                    context,
                  ).textTheme.headlineLarge!.copyWith(fontSize: 14),
                ),
                IconButton(
                  onPressed: () {
                    eventProvider.upDateIsFavoriteEvents(
                      event,
                      userProvider.user!.id,
                    );
                  },
                  icon: event.isFavorite
                      ? Icon(
                          AntDesign.heart_fill,
                          color: AppColors.primaryLight,
                        )
                      : Icon(
                          AntDesign.heart_outline,
                          color: AppColors.primaryLight,
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
