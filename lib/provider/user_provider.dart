import 'package:evently/models/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  UserModel? currentuser;
  void updateuser(UserModel? user) {
    currentuser = user;
    notifyListeners();
  }
}
