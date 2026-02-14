// ignore_for_file: use_key_in_widget_constructors

import 'package:evently/app_theme.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/provider/events_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class EventItem extends StatelessWidget {
  EventModel event;
  EventItem(this.event);

  @override
  Widget build(BuildContext context) {
    UserProvider userprovider = Provider.of<UserProvider>(context);
    bool isfavorite = userprovider.cheakfavitem(event.id);
    Size sizescreen = MediaQuery.sizeOf(context);
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(16),
          child: Image.asset(
            'assets/images/${event.categry.imagename}.png',
            height: sizescreen.height * 0.23,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Container(
          padding: EdgeInsets.all(8),
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(
                '${event.dateTime.day}',
                style: TextStyle(
                  color: AppTheme.lightmodeprimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                DateFormat('MMM').format(event.dateTime),
                style: TextStyle(
                  color: AppTheme.lightmodeprimary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          width: sizescreen.width - 32,
          bottom: 8,
          child: Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    event.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppTheme.black,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Gap(8),
                InkWell(
                  onTap: () {
                    if (isfavorite) {
                      userprovider.removeeventfav(event.id);
                      Provider.of<EventsProvider>(
                        listen: false,
                        context,
                      ).filterfavevent(userprovider.currentuser!.favitem);
                    } else {
                      userprovider.addeventfav(event.id);
                    }
                  },
                  child: Icon(
                    isfavorite
                        ? Icons.favorite_outlined
                        : Icons.favorite_border_outlined,
                    size: 25,
                    color: AppTheme.lightmodeprimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
