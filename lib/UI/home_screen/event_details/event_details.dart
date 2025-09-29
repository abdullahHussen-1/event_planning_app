import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/app_list_model.dart';
import '../../../provider/app_provider_theme.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_style.dart';
import '../widgets/custem_Elevated_Button.dart';

class EventDetails extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    int index = ModalRoute.of(context)!.settings.arguments as int;
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var theme = Provider.of<AppProviderTheme>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        centerTitle: true,
        title: Text(
          "event_details.eventDetails",
          style: AppStyle.medium20primary,
        ).tr(),
        iconTheme: IconThemeData(color: AppColors.primaryLight),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoute.editEventRoute);
            },
            icon: Image.asset(AppAssets.iconEditEvent),
          ),
          IconButton(
            onPressed: () {},
            icon: Image.asset(AppAssets.iconDeleteEvent),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizeWidth * 0.04,
          vertical: sizeHeight * 0.02,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: sizeWidth * 0.91,
                height: sizeHeight * 0.25,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      theme.mode == ThemeMode.dark
                          ? AppListModel.imageEventDark[index]
                          : AppListModel.imageEventLight[index],
                    ),
                    fit: BoxFit.fill,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              SizedBox(height: sizeHeight * 0.02),
              Text(
                "We Are Going To Play Football",
                style: AppStyle.medium24primary,
              ),
              SizedBox(height: sizeHeight * 0.02),
              CustemElevatedButton(
                text: "",
                checkIcon: true,
                onPressed: () {},
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: sizeWidth * 0.02),
                  child: Row(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        width: sizeWidth * 0.11,
                        height: sizeHeight * 0.06,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(
                          AppAssets.iconDays,
                          color: Theme.of(context).scaffoldBackgroundColor,
                        ),
                      ),
                      SizedBox(width: sizeWidth * 0.02),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "21 November 2024 ",
                            style: AppStyle.medium16primary,
                          ),
                          Text(
                            "12:12PM ",
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.primaryLight,
                      ),
                    ],
                  ),
                ),
              ),

              CustemElevatedButton(
                text: "",
                checkIcon: true,
                onPressed: () {},
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: sizeWidth * 0.02),
                  child: Row(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        width: sizeWidth * 0.11,
                        height: sizeHeight * 0.06,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(
                          AppAssets.iconLocation,
                          color: Theme.of(context).scaffoldBackgroundColor,
                        ),
                      ),
                      SizedBox(width: sizeWidth * 0.02),
                      Text("Cairo , Egypt", style: AppStyle.medium16primary),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.primaryLight,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: sizeHeight * 0.01),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primaryLight, width: 1),
                ),
                child: Image.asset("assets/images/location.png"),
              ),
              SizedBox(height: sizeHeight * 0.02),
              Text(
                "create_event.description",
                style: Theme.of(context).textTheme.labelSmall,
              ).tr(),
              SizedBox(height: sizeHeight * 0.01),
              Text(
                "Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.",
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
