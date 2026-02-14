import 'package:evently/firebase_service.dart';
import 'package:evently/models/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  UserModel? currentuser;
  void updateuser(UserModel? user) {
    currentuser = user;
    notifyListeners();
  }

  bool cheakfavitem(String eventid) {
    return currentuser!.favitem.contains(eventid);
  }

  void addeventfav(String eventid) {
    FirebaseService.addfavitems(eventid);
    currentuser!.favitem.add(eventid);
    notifyListeners();
  }

  void removeeventfav(String eventid) {
    FirebaseService.removefavitems(eventid);
    currentuser!.favitem.remove(eventid);
    notifyListeners();
  }
}
