import 'package:event_planning_app/model/model_users.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  ModelUsers? user;

  void changeUser(ModelUsers? newUser) {
    user = newUser;
    notifyListeners();
  }
}
