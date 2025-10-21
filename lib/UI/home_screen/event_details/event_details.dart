import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/provider/event_list_provider.dart';
import 'package:event_planning_app/provider/user_provider.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/event.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_style.dart';
import '../../../utils/toast_utils.dart';
import '../widgets/custem_Elevated_Button.dart';

class EventDetails extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Event event = ModalRoute.of(context)!.settings.arguments as Event;
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var eventProvider = Provider.of<EventListProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);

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
              Navigator.pushNamed(
                context,
                AppRoute.editEventRoute,
                arguments: event,
              );
            },
            icon: Image.asset(AppAssets.iconEditEvent),
          ),
          IconButton(
            onPressed: () {
              eventProvider.deleteEvent(
                id: event.id,
                uId: userProvider.user!.id,
              );
              Future.delayed(Duration(seconds: 1), () {
                ToastUtils.showToastMsg(
                  msg: "event_details.event_delete_successfully".tr(),
                  backgroundColor: AppColors.greenColor,
                  textColor: AppColors.whiteColor,
                );
                eventProvider.getAllEvent(userProvider.user!.id);
                Navigator.pop(context);
              });
            },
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
                    image: AssetImage(event.eventImage),
                    fit: BoxFit.fill,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              SizedBox(height: sizeHeight * 0.02),
              Text(event.title, style: AppStyle.medium24primary),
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
                            DateFormat(
                              'd MMMM yyyy',
                            ).format(event.eventDateTime),
                            style: AppStyle.medium16primary,
                          ),
                          Text(
                            event.eventTime,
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
                event.description,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
