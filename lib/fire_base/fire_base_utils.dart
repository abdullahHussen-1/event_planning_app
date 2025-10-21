import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_planning_app/fire_base/fire_base_online_utils.dart';
import 'package:event_planning_app/model/event.dart';

class FireBaseUtils {
  static CollectionReference<Event> getEventCollection(String id) {
    return FireBaseOnlineUtils.getUsersCollection()
        .doc(id)
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromFireStore(snapshot.data()!),
          toFirestore: (event, options) => event.toFireStore(),
        );
  }

  static Future<void> addEventToFireStore(Event event, String uId) {
    //todo 1 create collection
    CollectionReference<Event> collectionRef = getEventCollection(uId);
    //todo 2 create document
    DocumentReference<Event> docRef = collectionRef.doc();
    //todo 3 assign auto doc id
    event.id = docRef.id;
    //todo 4 save data in document
    return docRef.set(event);
  }
}
