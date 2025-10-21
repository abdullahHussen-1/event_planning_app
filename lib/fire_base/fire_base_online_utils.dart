import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_planning_app/model/model_users.dart';

class FireBaseOnlineUtils {
  static CollectionReference<ModelUsers> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(ModelUsers.collectionName)
        .withConverter<ModelUsers>(
          fromFirestore: (snapshot, options) =>
              ModelUsers.fromFireStore(snapshot.data()!),
          toFirestore: (user, options) => user.toFireStore(),
        );
  }

  static Future<void> addUserToFireStore(ModelUsers user) {
    return getUsersCollection().doc(user.id).set(user);
  }

  static Future<ModelUsers?> readUserFromFireBase(String id) async {
    DocumentSnapshot<ModelUsers> querySnapshot = await getUsersCollection()
        .doc(id)
        .get();
    return querySnapshot.data();
  }
}
