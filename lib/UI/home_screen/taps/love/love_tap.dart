import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/provider/event_list_provider.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home/widget/item_List_even.dart';

class LoveTap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var eventProvide = Provider.of<EventListProvider>(context);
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
            ),
            Expanded(
              child: eventProvide.eventFavoriteList.isEmpty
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
                      itemBuilder: (context, index) => ItemListEven(
                        event: eventProvide.eventFavoriteList[index],
                      ),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: sizeHeight * 0.02),
                      itemCount: eventProvide.eventFavoriteList.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
