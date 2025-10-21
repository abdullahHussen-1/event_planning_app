import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/provider/event_list_provider.dart';
import 'package:event_planning_app/provider/user_provider.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/event.dart';
import '../home/widget/item_List_even.dart';

class LoveTap extends StatefulWidget {
  @override
  State<LoveTap> createState() => _LoveTapState();
}

class _LoveTapState extends State<LoveTap> {
  late EventListProvider eventProvide;
  late var userProvider;

  List<Event> allFavorite = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPersistentFrameCallback((timeStamp) {
      eventProvide.getAllFavoriteEvents(userProvider.user!.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    eventProvide = Provider.of<EventListProvider>(context);
    userProvider = Provider.of<UserProvider>(context);
    // allFavorite = eventProvide.eventFavoriteList;
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(
          vertical: sizeHeight * 0.02,
          horizontal: sizeWidth * 0.04,
        ),
        child: Column(
          children: [
            CustemTextFormField(
              borderSideColor: AppColors.primaryLight,
              text: "Search for Event",
              hintStyleText: AppStyle.bold14primary,
              styleText: Theme.of(context).textTheme.labelSmall,
              prefixIcon: Image.asset(AppAssets.search),
              onChange: (text) {
                searchFavorite(text);
              },
            ),
            Expanded(
              child: allFavorite.isEmpty
                  ? eventProvide.eventFavoriteList.isEmpty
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
                              horizontal: sizeWidth * 0.01,
                            ),
                            itemBuilder: (context, index) => InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoute.detailsEventRoute,
                                  arguments:
                                      eventProvide.eventFavoriteList[index],
                                );
                              },
                              child: ItemListEven(
                                event: eventProvide.eventFavoriteList[index],
                              ),
                            ),
                            separatorBuilder: (context, index) =>
                                SizedBox(height: sizeHeight * 0.02),
                            itemCount: eventProvide.eventFavoriteList.length,
                          )
                  : ListView.separated(
                      padding: EdgeInsetsGeometry.symmetric(
                        vertical: sizeHeight * 0.02,
                        horizontal: sizeWidth * 0.01,
                      ),
                      itemBuilder: (context, index) => InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoute.detailsEventRoute,
                            arguments: allFavorite[index],
                          );
                        },
                        child: ItemListEven(event: allFavorite[index]),
                      ),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: sizeHeight * 0.02),
                      itemCount: allFavorite.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void searchFavorite(String text) async {
    List<Event> search = [];
    for (int i = 0; i < eventProvide.eventFavoriteList.length; i++) {
      if (eventProvide.eventFavoriteList[i].title.toLowerCase().contains(
        text.toLowerCase(),
      )) {
        search.add(eventProvide.eventFavoriteList[i]);
      }
    }

    allFavorite = search;

    setState(() {});
  }

  @override
  void dispose() {
    eventProvide.selectedIndex == 0
        ? eventProvide.getAllEvent(userProvider.user!.id)
        : eventProvide.getFilterEvent(userProvider.user!.id);
    super.dispose();
  }
}
