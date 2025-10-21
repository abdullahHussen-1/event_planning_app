import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/model/app_list_model.dart';
import 'package:event_planning_app/provider/app_provider_theme.dart';
import 'package:event_planning_app/provider/event_list_provider.dart';
import 'package:event_planning_app/provider/user_provider.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:event_planning_app/utils/toast_utils.dart';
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
  int selectIndex = 0;
  DateTime? selectDate;
  TimeOfDay? selectTime;

  final formKey = GlobalKey<FormState>();

  late TextEditingController titleController = TextEditingController();
  late TextEditingController descriptionController = TextEditingController();

  late String selectImage;
  late Event eventEdit;
  late EventListProvider eventProvider;
  late var userProvider;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    eventEdit = ModalRoute.of(context)!.settings.arguments as Event;
    eventProvider = Provider.of<EventListProvider>(context, listen: false);

    titleController = TextEditingController(text: eventEdit.title);
    descriptionController = TextEditingController(text: eventEdit.description);

    selectIndex = AppListModel.imageEventLight.indexOf(eventEdit.eventImage);
    //selectDate = eventEdit.eventDateTime;
    DateTime parsedTime = isArabicTime(eventEdit.eventTime)
        ? DateFormat('h:mm a', 'ar').parse(eventEdit.eventTime)
        : DateFormat.jm().parse(eventEdit.eventTime);
    selectTime = TimeOfDay.fromDateTime(parsedTime);
    selectImage = eventEdit.eventImage;
  }

  bool isArabicTime(String time) {
    return RegExp(r'[٠-٩]').hasMatch(time);
  }

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var theme = Provider.of<AppProviderTheme>(context);
    userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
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
                            ? AppListModel.imageEventDark[selectIndex!]
                            : AppListModel.imageEventLight[selectIndex!],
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
                        setState(() {
                          selectIndex = index;
                        });
                      },
                      child: EventTap(
                        text: AppListModel.eventNameCreate[index].tr(),
                        isSelected: selectIndex == index,
                        icon: AppListModel.iconNameCreate[index],
                      ),
                    ),
                    separatorBuilder: (_, __) =>
                        SizedBox(width: sizeWidth * 0.04),
                    itemCount: AppListModel.eventNameCreate.length,
                  ),
                ),
                SizedBox(height: sizeHeight * 0.01),

                Text(
                  "create_event.title",
                  style: Theme.of(context).textTheme.labelSmall,
                ).tr(),
                CustemTextFormField(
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
                    if (text!.trim().isEmpty) {
                      return "create_event.errorTitle".tr();
                    }
                    return null;
                  },
                  text: '',
                ),

                SizedBox(height: sizeHeight * 0.01),

                Text(
                  "create_event.description",
                  style: Theme.of(context).textTheme.labelSmall,
                ).tr(),
                CustemTextFormField(
                  controller: descriptionController,
                  hintStyleText:
                      Theme.of(context).textTheme.labelLarge as TextStyle,
                  styleText: Theme.of(context).textTheme.labelSmall,
                  borderSideColor: Theme.of(context).cardColor,
                  maxLines: 4,
                  validatorfancetion: (text) {
                    if (text!.trim().isEmpty) {
                      return "create_event.errorDescription".tr();
                    }
                    return null;
                  },
                  text: '',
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
                    const Spacer(),
                    TextButton(
                      onPressed: chooseDate,
                      child: Text(
                        DateFormat(
                          'dd MMMM yyyy',
                        ).format(selectDate ?? eventEdit.eventDateTime),
                        style: AppStyle.medium16primary,
                      ),
                    ),
                  ],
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
                    const Spacer(),
                    TextButton(
                      onPressed: chooseTime,
                      child: Text(
                        selectTime?.format(context) ?? eventEdit.eventTime,
                        style: AppStyle.medium16primary,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: sizeHeight * 0.02),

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
      initialDate: selectDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (choose != null) {
      selectDate = choose;
      setState(() {});
    }
  }

  void chooseTime() async {
    var choose = await showTimePicker(
      context: context,
      initialTime: selectTime ?? TimeOfDay.now(),
    );
    if (choose != null) setState(() => selectTime = choose);
  }

  void checkUpdateEvent() {
    if (formKey.currentState!.validate()) {
      Event eventUpdate = Event(
        id: eventEdit.id,
        eventName: AppListModel.eventNameCreate[selectIndex],
        title: titleController.text,
        description: descriptionController.text,
        eventImage: AppListModel.imageEventLight[selectIndex],
        eventDateTime: selectDate ?? eventEdit.eventDateTime,
        eventTime: selectTime == null
            ? eventEdit.eventTime
            : selectTime!.format(context),
        isFavorite: eventEdit.isFavorite,
      );
      print(selectDate);
      eventProvider.upDateEvent(eventUpdate, userProvider.user!.id);

      Future.delayed(const Duration(seconds: 1), () {
        ToastUtils.showToastMsg(
          msg: "edit_event.event_updated_successfully".tr(),
          backgroundColor: AppColors.greenColor,
          textColor: AppColors.whiteColor,
        );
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
    eventProvider.selectedIndex == 0
        ? eventProvider.getAllEvent(userProvider.user!.id)
        : eventProvider.getFilterEvent(userProvider.user!.id);
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
