import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/taps/home/widget/event_tap.dart';
import 'package:event_planning_app/UI/home_screen/taps/home/widget/item_List_even.dart';
import 'package:event_planning_app/model/app_list_model.dart';
import 'package:event_planning_app/provider/event_list_provider.dart';
import 'package:event_planning_app/provider/user_provider.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTap extends StatefulWidget {
  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  late EventListProvider eventProvider;

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    eventProvider = Provider.of<EventListProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);

    if (eventProvider.eventList.isEmpty) {
      eventProvider.getAllEvent(userProvider.user!.id);
    }
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).primaryColor,
        title: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("home.welcome", style: AppStyle.regular14white).tr(),
                  Text(
                    userProvider.user!.name,
                    style: AppStyle.bold24white,
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                ],
              ),
            ),
            Image.asset(AppAssets.sunMode),
            Container(
              padding: EdgeInsets.all(8),
              margin: EdgeInsets.symmetric(horizontal: sizeHeight * 0.02),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadiusGeometry.circular(8),
              ),
              child: Text(
                context.locale.toString().toUpperCase(),
                style: TextStyle(color: Theme.of(context).primaryColor),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsetsGeometry.symmetric(horizontal: sizeWidth * 0.03),

            height: sizeHeight * 0.14,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadiusGeometry.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizeHeight * 0.01),
                Row(
                  children: [
                    Image.asset(AppAssets.map, color: AppColors.whiteColor),
                    SizedBox(width: sizeWidth * 0.02),
                    Text("Cairo , Egypt", style: AppStyle.medium14white),
                  ],
                ),

                DefaultTabController(
                  length: AppListModel.eventName.length,
                  child: TabBar(
                    isScrollable: true,
                    labelPadding: EdgeInsetsGeometry.zero,
                    tabAlignment: TabAlignment.start,
                    indicatorColor: AppColors.transparentColor,
                    dividerColor: AppColors.transparentColor,
                    onTap: (value) {
                      eventProvider.changeSelectIndex(
                        value,
                        userProvider.user!.id,
                      );
                    },
                    tabs: List.generate(
                      AppListModel.eventName.length,
                      (index) => EventTap(
                        text: AppListModel.eventName[index].tr(),
                        icon: AppListModel.iconName[index],
                        isSelected:
                            eventProvider.selectedIndex ==
                            AppListModel.eventName.indexOf(
                              AppListModel.eventName[index],
                            ),
                        isCreate: false,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: eventProvider.eventFilterList.isEmpty
                ? Center(
                    child: Text(
                      "home.no_events_found",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineLarge!.copyWith(fontSize: 24),
                    ).tr(),
                  )
                : ListView.separated(
                    padding: EdgeInsetsGeometry.symmetric(
                      vertical: sizeHeight * 0.02,
                      horizontal: sizeWidth * 0.04,
                    ),
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoute.detailsEventRoute,
                          arguments: eventProvider.eventFilterList[index],
                        );
                      },
                      child: ItemListEven(
                        event: eventProvider.eventFilterList[index],
                      ),
                    ),
                    separatorBuilder: (context, index) =>
                        SizedBox(height: sizeHeight * 0.02),
                    itemCount: eventProvider.eventFilterList.length,
                  ),
          ),
        ],
      ),
    );
  }
}
