import 'package:evently/tabs/home/home_header.dart';
import 'package:evently/widget/event_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeHeader(),
        Gap(16),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (BuildContext context, int index) => EventItem(),
            separatorBuilder: (BuildContext context, int index) => Gap(16),
            itemCount: 20,
          ),
        ),
      ],
    );
  }
}
