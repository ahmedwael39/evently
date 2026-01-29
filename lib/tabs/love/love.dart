import 'package:evently/widget/def_text_form_field.dart';
import 'package:evently/widget/event_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Love extends StatelessWidget {
  const Love({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController searchcontroller = TextEditingController();
    return SafeArea(
      child: Column(
        children: [
          Gap(32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: DefTextFormField(
              hinttext: 'Search',

              controller: searchcontroller,
              prefiexiconname: 'Icon Search',
              onChanged: (queue) {},
            ),
          ),
          Gap(16),
          // Expanded(
          //   child: ListView.separated(
          //     padding: EdgeInsets.symmetric(horizontal: 16),
          //     itemBuilder: (BuildContext context, int index) => EventItem(),
          //     separatorBuilder: (BuildContext context, int index) => Gap(16),
          //     itemCount: 20,
          //   ),
          // ),
        ],
      ),
    );
  }
}
