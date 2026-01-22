import 'package:flutter/material.dart';

class CategoryModel {
  String id;
  String name;
  IconData icon;
  String imagename;
  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.imagename,
  });
  static List<CategoryModel> categories = [
    CategoryModel(
      id: '1',
      name: 'Sport',
      icon: Icons.sports_basketball_rounded,
      imagename: 'Sport',
    ),
    CategoryModel(
      id: '2',
      name: 'Birthday',
      icon: Icons.cake_outlined,
      imagename: 'Birthday',
    ),
    CategoryModel(
      id: '3',
      name: 'Exhibition',
      icon: Icons.adb,
      imagename: 'Exhibition',
    ),
    CategoryModel(
      id: '4',
      name: 'Gaming',
      icon: Icons.games_rounded,
      imagename: 'Gaming',
    ),
    CategoryModel(
      id: '5',
      name: 'Holiday',
      icon: Icons.holiday_village_rounded,
      imagename: 'Holiday',
    ),
    CategoryModel(
      id: '6',
      name: 'Workshop',
      icon: Icons.work_history_outlined,
      imagename: 'Workshop',
    ),
    CategoryModel(
      id: '7',
      name: 'Eating',
      icon: Icons.food_bank,
      imagename: 'Eating',
    ),
    CategoryModel(
      id: '8',
      name: 'Meeting',
      icon: Icons.more_outlined,
      imagename: 'Meeting',
    ),
    CategoryModel(
      id: '9',
      name: 'Bookclub',
      icon: Icons.book,
      imagename: 'Book Club',
    ),
  ];
}
