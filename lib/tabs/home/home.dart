import 'package:evently/firebase_service.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/provider/events_provider.dart';
import 'package:evently/tabs/home/home_header.dart';
import 'package:evently/widget/event_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  

  @override
  Widget build(BuildContext context) {

   EventsProvider eventprovider=Provider.of<EventsProvider>(context);
    return Column(
      children: [
        HomeHeader(filterevent: eventprovider.filterevent),
        Gap(16),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (BuildContext context, int index) =>
                EventItem(eventprovider.displayevents[index]),
            separatorBuilder: (BuildContext context, int index) => Gap(16),
            itemCount: eventprovider.displayevents.length,
          ),
        ),
      ],
    );
  }
}
