import 'package:evently/firebase_service.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:flutter/material.dart';

class EventsProvider with ChangeNotifier {
  List<EventModel> allevents = [];
  List<EventModel> displayevents = [];
  List<EventModel> favevents = [];
  Future<void> getdata() async {
    allevents = await FirebaseService.getEvent();
    displayevents = allevents;
    notifyListeners();
  }

  void filterevent(CategoryModel? category) {
    if (category == null) {
      displayevents = allevents;
    } else {
      displayevents = allevents
          .where((event) => event.categry == category)
          .toList();
    }
    notifyListeners();
  }

  void filterfavevent(List<String> favitem) {
    favevents = allevents.where((event) =>
    favitem.contains(event.id)).toList();
    notifyListeners();
  }
}
