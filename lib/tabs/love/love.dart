import 'package:evently/provider/events_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/widget/def_text_form_field.dart';
import 'package:evently/widget/event_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class Love extends StatefulWidget {
  const Love({super.key});

  @override
  State<Love> createState() => _LoveState();
}

class _LoveState extends State<Love> {
  late EventsProvider proviser;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      List<String> favitemid= Provider.of<UserProvider>(listen: false, context).currentuser!.favitem ;
    proviser.filterfavevent(favitemid);
    });
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController searchcontroller = TextEditingController();
    EventsProvider proviser = Provider.of<EventsProvider>(context);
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
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (BuildContext context, int index) =>
                  EventItem(proviser.favevents[index]),
              separatorBuilder: (BuildContext context, int index) => Gap(16),
              itemCount: proviser.favevents.length,
            ),
          ),
        ],
      ),
    );
  }
}
