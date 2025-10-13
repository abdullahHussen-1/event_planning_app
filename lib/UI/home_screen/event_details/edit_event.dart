import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/model/app_list_model.dart';
import 'package:event_planning_app/provider/app_provider_theme.dart';
import 'package:event_planning_app/provider/event_list_provider.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/event.dart';
import '../../../utils/app_assets.dart';
import '../taps/home/widget/event_tap.dart';
import '../widgets/custem_Elevated_Button.dart';

class EditEvent extends StatefulWidget {
  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  //todo number image list
  //late int selectIndex;
  int? selectIndex;
  DateTime? selectDate;
  TimeOfDay? selectTime;
  var formKey = GlobalKey<FormState>();
  bool checkDate = true;
  bool checkTime = true;
  TextEditingController titleController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();
  String selectImage = '';
  late Event eventEdit;
  late EventListProvider eventProvider;

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var theme = Provider.of<AppProviderTheme>(context);
    eventProvider = Provider.of<EventListProvider>(context);
    eventEdit = ModalRoute.of(context)!.settings.arguments as Event;
    if (selectIndex == null) {
      selectIndex = AppListModel.imageEventLight.indexOf(eventEdit.eventImage);
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        centerTitle: true,
        title: Text(
          "edit_event.editEvent",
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
                                  AppListModel.imageEventDark[selectIndex!]
                            : selectImage =
                                  AppListModel.imageEventLight[selectIndex!],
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
                  controller: titleController.text.isEmpty
                      ? titleController = TextEditingController(
                          text: eventEdit.title,
                        )
                      : titleController = TextEditingController(
                          text: titleController.text,
                        ),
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
                  controller: descriptionController.text.isEmpty
                      ? descriptionController = TextEditingController(
                          text: eventEdit.description,
                        )
                      : descriptionController = TextEditingController(
                          text: descriptionController.text,
                        ),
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
                            ? "${eventEdit.eventDateTime.day}/${eventEdit.eventDateTime.month}/${eventEdit.eventDateTime.year}"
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
                            ? eventEdit.eventTime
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
                  onPressed: checkUpdateEvent,
                  text: "edit_event.updateEvent".tr(),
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

  void checkUpdateEvent() {
    if (formKey.currentState!.validate() && checkDate && checkTime) {
      selectDate ??= eventEdit.eventDateTime;
      if (selectTime == null) {
        DateTime dateTime;
        dateTime = DateFormat.jm().parse(eventEdit.eventTime);
        selectTime = TimeOfDay.fromDateTime(dateTime);
      }

      Event eventUpdate = Event(
        id: eventEdit.id,
        eventName: AppListModel.eventNameCreate[selectIndex!],
        title: titleController.text,
        description: descriptionController.text,
        eventImage: selectImage,
        eventDateTime: selectDate!,
        eventTime: selectTime!.format(context),
      );
      eventProvider.upDateEvent(eventUpdate);
      Future.delayed(Duration(seconds: 1), () {
        print("ssssssssssssss");
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoute.homeRoute,
          (route) => false,
        );
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    eventProvider.getAllEvent();
  }
}
