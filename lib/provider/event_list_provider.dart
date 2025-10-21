import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/model/app_list_model.dart';
import 'package:flutter/material.dart';

import '../fire_base/fire_base_utils.dart';
import '../model/event.dart';
import '../utils/app_colors.dart';
import '../utils/toast_utils.dart';

class EventListProvider extends ChangeNotifier {
  List<Event> eventList = [];
  List<Event> eventFilterList = [];
  List<Event> eventFavoriteList = [];

  int selectedIndex = 0;

  void getAllEvent(String uId) async {
    //todo get all event
    QuerySnapshot<Event> querySnapshot = await FireBaseUtils.getEventCollection(
      uId,
    ).get();
    eventList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();
    eventFilterList = eventList;
    //todo sort event
    eventFilterList.sort((event1, event2) {
      return event1.eventDateTime.compareTo(event2.eventDateTime);
    });
    notifyListeners();
  }

  //todo filter use provider
  void getFilterEvent(String uId) async {
    QuerySnapshot<Event> querySnapshot = await FireBaseUtils.getEventCollection(
      uId,
    ).get();
    eventList = querySnapshot.docs.map((e) {
      return e.data();
    }).toList();

    eventFilterList = eventList.where((event) {
      return event.eventName.trim() ==
          AppListModel.eventName[selectedIndex].trim();
    }).toList();

    //todo sort event
    eventFilterList.sort((event1, event2) {
      return event1.eventDateTime.compareTo(event2.eventDateTime);
    });
    notifyListeners();
  }

  //todo filter use fire store
  void getFilterAndSortEventFireStore(String uId) async {
    QuerySnapshot<Event> querySnapshot =
        await FireBaseUtils.getEventCollection(uId)
            //todo orderBy =>sort
            .orderBy('event_date_time')
            //todo filter=>where
            .where(
              'event_name',
              isEqualTo: AppListModel.eventName[selectedIndex],
            )
            .get();
    eventFilterList = querySnapshot.docs.map((event) {
      return event.data();
    }).toList();

    notifyListeners();
  }

  Future<void> upDateEvent(Event upDateEvent, String uId) async {
    CollectionReference<Event> collectionReference =
        await FireBaseUtils.getEventCollection(uId);
    collectionReference.doc(upDateEvent.id).update({
      'event_name': upDateEvent.eventName,
      'event_image': upDateEvent.eventImage,
      'event_time': upDateEvent.eventTime,
      'event_date_time': upDateEvent.eventDateTime.millisecondsSinceEpoch,
      'title': upDateEvent.title,
      'description': upDateEvent.description,
      'is_favorite': upDateEvent.isFavorite,
    });
    notifyListeners();
  }

  void upDateIsFavoriteEvents(Event upDateEvent, String uId) async {
    CollectionReference<Event> collectionReference =
        await FireBaseUtils.getEventCollection(uId);
    collectionReference
        .doc(upDateEvent.id)
        ///                                                online
        .update({'is_favorite': !upDateEvent.isFavorite})
        .then((value) {
          ToastUtils.showToastMsg(
            msg: "edit_event.event_updated_successfully".tr(),
            backgroundColor: AppColors.greenColor,
            textColor: AppColors.whiteColor,
          );
        });
    /*
        //ofline
        .timeout(
          Duration(seconds: 1),
          onTimeout: () {
            ToastUtils.showToastMsg(
              msg: "edit_event.event_updated_successfully".tr(),
              backgroundColor: AppColors.greenColor,
              textColor: AppColors.whiteColor,
            );
          },
        );*/
    selectedIndex == 0 ? getAllEvent(uId) : getFilterEvent(uId);
  }

  void getAllFavoriteEvents(String uId) {
    getAllEvent(uId);
    eventFavoriteList = eventList.where((element) {
      return element.isFavorite == true;
    }).toList();
  }

  void deleteEvent({required String id, required String uId}) async {
    CollectionReference<Event> querySnapshot =
        await FireBaseUtils.getEventCollection(uId);
    querySnapshot.doc(id).delete();
    notifyListeners();
  }

  void changeSelectIndex(int newSelectIndex, String uId) {
    selectedIndex = newSelectIndex;
    selectedIndex == 0 ? getAllEvent(uId) : getFilterEvent(uId);
  }
}
