import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_planning_app/model/app_list_model.dart';
import 'package:flutter/material.dart';

import '../fire_base/fire_base_utils.dart';
import '../model/event.dart';

class EventListProvider extends ChangeNotifier {
  List<Event> eventList = [];
  List<Event> eventFilterList = [];
  List<Event> eventFavoriteList = [];
  int selectedIndex = 0;

  void getAllEvent() async {
    //todo get all event
    QuerySnapshot<Event> querySnapshot =
        await FireBaseUtils.getEventCollection().get();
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
  void getFilterEvent() async {
    QuerySnapshot<Event> querySnapshot =
        await FireBaseUtils.getEventCollection().get();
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
  void getFilterAndSortEventFireStore() async {
    QuerySnapshot<Event> querySnapshot =
        await FireBaseUtils.getEventCollection()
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

  Future<void> upDateEvent(Event upDateEvent) async {
    CollectionReference<Event> collectionReference =
        await FireBaseUtils.getEventCollection();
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

  void upDateIsFavoriteEvents(Event upDateEvent) async {
    CollectionReference<Event> collectionReference =
        await FireBaseUtils.getEventCollection();
    collectionReference.doc(upDateEvent.id).update({
      'is_favorite': !upDateEvent.isFavorite,
    });
    eventFilterList.forEach((element) {
      if (element.isFavorite == true) {
        eventFavoriteList.add(element);
      }
    });
    eventFavoriteList.sort((event1, event2) {
      return event1.eventDateTime.compareTo(event2.eventDateTime);
    });
    notifyListeners();
  }

  void deleteEvent({required String id}) async {
    CollectionReference<Event> querySnapshot =
        await FireBaseUtils.getEventCollection();
    querySnapshot.doc(id).delete();
    notifyListeners();
  }

  void changeSelectIndex(int newSelectIndex) {
    selectedIndex = newSelectIndex;
    selectedIndex == 0 ? getAllEvent() : getFilterEvent();
  }
}
