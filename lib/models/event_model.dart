import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/category_model.dart';

class EventModel {
  String id;
  CategoryModel categry;
  String title;
  String description;
  DateTime dateTime;
  EventModel({
     this.id='',
    required this.categry,
    required this.title,
    required this.description,
    required this.dateTime,
  });
  // toJson
  Map<String, dynamic> toJson() => {
    'id': id,
    'categryId': categry.id,
    'title': title,
    'description': description,
    'timestamp': Timestamp.fromDate(dateTime),
  };

  // fromJson
  EventModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        categry: CategoryModel.categories.firstWhere(
          (catagory) => catagory.id == json['categryId'],
        ),
        title: json['title'],
        description: json['description'],
        dateTime: (json['timestamp'] as Timestamp).toDate(),
      );
}
