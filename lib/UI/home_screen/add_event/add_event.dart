import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/fire_base/fire_base_utils.dart';
import 'package:event_planning_app/model/app_list_model.dart';
import 'package:event_planning_app/provider/app_provider_theme.dart';
import 'package:event_planning_app/provider/user_provider.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:event_planning_app/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/event.dart';
import '../../../provider/event_list_provider.dart';
import '../../../utils/app_assets.dart';
import '../taps/home/widget/event_tap.dart';
import '../widgets/custem_Elevated_Button.dart';

class AddEvent extends StatefulWidget {
  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectIndex = 0;
  DateTime? selectDate;
  TimeOfDay? selectTime;
  var formKey = GlobalKey<FormState>();
  bool checkDate = true;
  bool checkTime = true;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  String selectImage = '';
  late EventListProvider eventProvider;
  late var userProvider;

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var theme = Provider.of<AppProviderTheme>(context);
    userProvider = Provider.of<UserProvider>(context);
    eventProvider = Provider.of<EventListProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        centerTitle: true,
        title: Text(
          "create_event.createEvent",
          style: AppStyle.medium20primary,
        ).tr(),
        iconTheme: IconThemeData(color: AppColors.primaryLight),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizeWidth * 0.04,
          vertical: sizeHeight * 0.02,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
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
                            ? selectImage =
                                  AppListModel.imageEventDark[selectIndex]
                            : selectImage =
                                  AppListModel.imageEventLight[selectIndex],
                      ),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                SizedBox(height: sizeHeight * 0.01),
                SizedBox(
                  height: sizeHeight * 0.09,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        selectIndex = index;
                        setState(() {});
                      },
                      child: EventTap(
                        text: AppListModel.eventNameCreate[index].tr(),
                        isSelected: selectIndex == index,
                        icon: AppListModel.iconNameCreate[index],
                      ),
                    ),
                    separatorBuilder: (context, index) =>
                        SizedBox(width: sizeWidth * 0.04),
                    itemCount: AppListModel.eventNameCreate.length,
                  ),
                ),
                SizedBox(height: sizeHeight * 0.01),
                Text(
                  "create_event.title",
                  style: Theme.of(context).textTheme.labelSmall,
                ).tr(),
                SizedBox(height: sizeHeight * 0.01),
                CustemTextFormField(
                  text: "create_event.eventTitle".tr(),
                  controller: titleController,
                  prefixIcon: Image.asset(
                    AppAssets.iconEventTitle,
                    color: Theme.of(context).cardColor,
                  ),
                  hintStyleText:
                      Theme.of(context).textTheme.labelLarge as TextStyle,
                  styleText: Theme.of(context).textTheme.labelSmall,
                  borderSideColor: Theme.of(context).cardColor,
                  validatorfancetion: (text) {
                    if (text!.trim().isEmpty || text == null) {
                      return "create_event.errorTitle".tr();
                    }
                    return null;
                  },
                ),
                SizedBox(height: sizeHeight * 0.01),
                Text(
                  "create_event.description",
                  style: Theme.of(context).textTheme.labelSmall,
                ).tr(),
                SizedBox(height: sizeHeight * 0.01),
                CustemTextFormField(
                  text: "create_event.eventDescription".tr(),
                  controller: descriptionController,
                  hintStyleText:
                      Theme.of(context).textTheme.labelLarge as TextStyle,
                  styleText: Theme.of(context).textTheme.labelSmall,
                  borderSideColor: Theme.of(context).cardColor,
                  maxLines: 4,
                  validatorfancetion: (text) {
                    if (text!.trim().isEmpty || text == null) {
                      return "create_event.errorDescription".tr();
                    }
                    return null;
                  },
                ),
                SizedBox(height: sizeHeight * 0.02),
                Row(
                  children: [
                    Image.asset(
                      AppAssets.iconDays,
                      color: Theme.of(context).highlightColor,
                    ),
                    SizedBox(width: sizeWidth * 0.02),
                    Text(
                      "create_event.eventDate",
                      style: Theme.of(context).textTheme.labelSmall,
                    ).tr(),
                    Spacer(),
                    TextButton(
                      onPressed: chooseDate,
                      child: Text(
                        selectDate == null
                            ? "create_event.chooseDate"
                            : "${selectDate!.day}/${selectDate!.month}/${selectDate!.year}",
                        style: AppStyle.medium16primary,
                      ).tr(),
                    ),
                  ],
                ),
                checkDate
                    ? SizedBox()
                    : Container(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "create_event.errorDate",
                          style: AppStyle.error16red,
                        ).tr(),
                      ),
                Row(
                  children: [
                    Image.asset(
                      AppAssets.iconTime,
                      color: Theme.of(context).highlightColor,
                    ),
                    SizedBox(width: sizeWidth * 0.02),
                    Text(
                      "create_event.eventTime",
                      style: Theme.of(context).textTheme.labelSmall,
                    ).tr(),
                    Spacer(),
                    TextButton(
                      onPressed: chooseTime,
                      child: Text(
                        selectTime == null
                            ? "create_event.chooseTime"
                            : selectTime!.format(context),
                        style: AppStyle.medium16primary,
                      ).tr(),
                    ),
                  ],
                ),
                checkTime
                    ? SizedBox()
                    : Container(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "create_event.errorTime",
                          style: AppStyle.error16red,
                        ).tr(),
                      ),
                SizedBox(height: sizeHeight * 0.012),
                Text(
                  "create_event.location",
                  style: Theme.of(context).textTheme.labelSmall,
                ).tr(),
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
                        Text(
                          "create_event.chooseEventLocation",
                          style: AppStyle.medium16primary,
                        ).tr(),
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
                CustemElevatedButton(
                  onPressed: checkCreateEvent,
                  text: "create_event.addEvent".tr(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var choose = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    selectDate = choose;
    setState(() {});
  }

  void chooseTime() async {
    var choose = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    selectTime = choose;

    setState(() {});
  }

  void checkCreateEvent() {
    if (selectDate == null) {
      checkDate = false;
      setState(() {});
    } else {
      checkDate = true;
      setState(() {});
    }
    if (selectTime == null) {
      checkTime = false;
      setState(() {});
    } else {
      checkTime = true;
      setState(() {});
    }
    if (formKey.currentState!.validate() && checkDate && checkTime) {
      //todo add in fire store
      Event event = Event(
        eventName: AppListModel.eventNameCreate[selectIndex],
        title: titleController.text,
        description: descriptionController.text,
        eventImage: selectImage,
        eventDateTime: selectDate!,
        eventTime: formatTimeLocalized(selectTime, context),
      );

      FireBaseUtils.addEventToFireStore(event, userProvider.user.id).then((
        value,
      ) {
        //online
        ToastUtils.showToastMsg(
          msg: "create_event.event_added_successfully".tr(),
          backgroundColor: AppColors.primaryLight,
          textColor: AppColors.whiteColor,
        );
        eventProvider.selectedIndex == 0
            ? eventProvider.getAllEvent(userProvider.user.id)
            : eventProvider.getFilterEvent(userProvider.user.id);
        Navigator.pop(context);
      });
      /*
      ofline firebase fireStore
      .timeout(
        Duration(seconds: 1),
        onTimeout: () {
          ToastUtils.showToastMsg(
            msg: "create_event.event_added_successfully".tr(),
            backgroundColor: AppColors.primaryLight,
            textColor: AppColors.whiteColor,
          );
          eventProvider.selectedIndex == 0
              ? eventProvider.getAllEvent()
              : eventProvider.getFilterEvent();
          Navigator.pop(context);
        },
      );*/
    }
  }

  String formatTimeLocalized(TimeOfDay? time, BuildContext context) {
    if (time == null) {
      return "";
    }
    final now = DateTime.now();
    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    final locale = context.locale.languageCode;
    return DateFormat('hh:mm a', locale).format(dateTime);
  }
}
