import 'package:event_planning_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class AppListModel {
  static List<String> eventName = [
    "home.all",
    "home.sport",
    "home.birthday",
    "home.meeting",
    "home.gaming",
    "home.workShop",
    "home.bookClub",
    "home.exhibition",
    "home.holiday",
    "home.eating",
  ];

  static List<IconData> iconName = [
    EvaIcons.grid_outline,
    FontAwesome.basketball_solid,
    LineAwesome.birthday_cake_solid,
    Bootstrap.people,
    Bootstrap.controller,
    Bootstrap.tools,
    EvaIcons.book,
    Bootstrap.image,
    Bootstrap.sun,
    FontAwesome.utensils_solid,
  ];

  static List<String> eventNameCreate = [
    "home.sport",
    "home.birthday",
    "home.meeting",
    "home.gaming",
    "home.workShop",
    "home.bookClub",
    "home.exhibition",
    "home.holiday",
    "home.eating",
  ];

  static List<IconData> iconNameCreate = [
    FontAwesome.basketball_solid,
    LineAwesome.birthday_cake_solid,
    Bootstrap.people,
    Bootstrap.controller,
    Bootstrap.tools,
    EvaIcons.book,
    Bootstrap.image,
    Bootstrap.sun,
    FontAwesome.utensils_solid,
  ];
  static List<String> imageEventLight = [
    AppAssets.eventSportLight,
    AppAssets.book_club_birthdayLight,
    AppAssets.eventMeetingLight,
    AppAssets.eventGamingLight,
    AppAssets.eventWorkShopLight,
    AppAssets.eventBookClubLight,
    AppAssets.eventExhibitionLight,
    AppAssets.eventHolidayLight,
    AppAssets.eventEatingLight,
  ];
  static List<String> imageEventDark = [
    AppAssets.eventSportDark,
    AppAssets.eventBirthdayDark,
    AppAssets.eventMeetingDark,
    AppAssets.eventGamingDark,
    AppAssets.eventWorkShopDark,
    AppAssets.eventBookClubDark,
    AppAssets.eventExhibitionDark,
    AppAssets.eventHolidayDark,
    AppAssets.eventEatingDark,
  ];
}
