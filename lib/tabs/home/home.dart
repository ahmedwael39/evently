import 'package:evently/firebase_service.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/tabs/home/home_header.dart';
import 'package:evently/widget/event_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<EventModel> allevents = [];
  List<EventModel> displayevents = [];
  @override
  void initState() {
    super.initState();
    getdata();
  }

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [
        HomeHeader(filterevent: filterevent),
        Gap(16),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (BuildContext context, int index) =>
                EventItem(displayevents[index]),
            separatorBuilder: (BuildContext context, int index) => Gap(16),
            itemCount: displayevents.length,
          ),
        ),
      ],
    );
  }

  Future<void> getdata() async {
    allevents = await FirebaseService.getEvent();
    displayevents = allevents;
    setState(() {});
  }

  void filterevent(CategoryModel? category) {
    if (category == null) {
      displayevents = allevents;
    } else {
      displayevents = allevents.where((event) => event.categry == category).toList();
    }
    setState(() {});
  }
}
