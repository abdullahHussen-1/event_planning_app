import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/taps/home/home_tap.dart';
import 'package:event_planning_app/UI/home_screen/taps/love/love_tap.dart';
import 'package:event_planning_app/UI/home_screen/taps/map/map_tap.dart';
import 'package:event_planning_app/UI/home_screen/taps/profile/profile_tap.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;
  List<IconData> unselectedIconList = [
    Icons.home_outlined,
    AntDesign.environment_outline,
    Icons.favorite_border_outlined,
    Icons.person_outline,
  ];
  List<IconData> selectedIconList = [
    Icons.home,
    AntDesign.environment_fill,
    Icons.favorite,
    Icons.person,
  ];
  List<String> labelIcon = ["home", "map", "love", "profile"];
  List<Widget> taps = [HomeTap(), MapTap(), LoveTap(), ProfileTap()];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: taps[selectedIndex],
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoute.addEventRoute);
          },
          child: Icon(Icons.add, color: AppColors.whiteColor, size: 40),
          backgroundColor: Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(50),
            side: BorderSide(color: AppColors.whiteColor, width: 5),
          ),
        ),
        bottomNavigationBar: AnimatedBottomNavigationBar.builder(
          backgroundColor: Theme.of(context).primaryColor,
          itemCount: 4,
          tabBuilder: (index, isActive) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isActive
                      ? selectedIconList[index]
                      : unselectedIconList[index],
                  color: AppColors.whiteColor,
                ),
                Text(
                  "BottomNavigationBar.${labelIcon[index]}",
                  style: AppStyle.bold12white,
                ).tr(),
              ],
            );
          },
          activeIndex: selectedIndex,
          gapLocation: GapLocation.center,
          notchSmoothness: NotchSmoothness.defaultEdge,
          onTap: (index) => setState(() => selectedIndex = index),
          //other params
        ),
      ),
    );
  }
}
