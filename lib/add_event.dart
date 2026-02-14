import 'package:evently/app_theme.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/tabs/home/tab_item.dart';
import 'package:evently/ui_toat.dart';
import 'package:evently/widget/def_bottom.dart';
import 'package:evently/widget/def_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

// ignore: must_be_immutable
class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  CategoryModel selectedcategory = CategoryModel.categories.first;
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController descontroller = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  int currentindex = 0;
  DateTime? selecteddate;
  TimeOfDay? selectedtime;
  DateFormat dateFormat = DateFormat('d/M/yyyy');

  @override
  Widget build(BuildContext context) {
    Size sizescreen = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0.0,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: AppTheme.lightmodeprimary),
        ),
        title: Text(
          'Create Event',
          style: TextStyle(
            color: AppTheme.lightmodeprimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Gap(16),
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: Image.asset(
                  'assets/images/${selectedcategory.imagename}.png',
                  height: sizescreen.height * 0.23,

                  fit: BoxFit.fill,
                ),
              ),
              Gap(16),
              DefaultTabController(
                length: CategoryModel.categories.length,
                child: TabBar(
                  physics: BouncingScrollPhysics(),
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  labelPadding: EdgeInsets.only(left: 10),
                  indicatorColor: Colors.transparent,
                  tabs: CategoryModel.categories
                      .map(
                        (category) => TabItem(
                          labal: category.name,
                          icon: category.icon,
                          isselected:
                              currentindex ==
                              CategoryModel.categories.indexOf(category),
                          selectedforground: AppTheme.white,
                          selectedbackground: AppTheme.lightmodeprimary,
                          unselectedforground: AppTheme.lightmodeprimary,
                        ),
                      )
                      .toList(),
                  onTap: (index) {
                    if (index == currentindex) return;
                    currentindex = index;
                    selectedcategory = CategoryModel.categories[currentindex];
                    setState(() {});
                  },
                ),
              ),
              Gap(14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Form(
                  key: formkey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Title',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Gap(8),
                      DefTextFormField(
                        controller: titlecontroller,
                        hinttext: 'Event Title',
                        prefiexiconname: 'svg text',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Title can not be Empty';
                          }
                          return null;
                        },
                      ),
                      Gap(16),
                      Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Gap(8),
                      DefTextFormField(
                        controller: descontroller,
                        maxLines: 4,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Description can not be Empty';
                          }
                          return null;
                        },
                        hinttext: 'Event Description',
                      ),
                      // Gap(10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/Calender.svg',
                            // ignore: deprecated_member_use
                            color: AppTheme.black,
                          ),
                          Gap(10),
                          Text(
                            'Event Date',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          TextButton(
                            onPressed: () async {
                              DateTime? date = await showDatePicker(
                                context: context,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(
                                  Duration(days: 9999999),
                                ),
                                initialEntryMode:
                                    DatePickerEntryMode.calendarOnly,
                              );
                              if (date != null) {
                                selecteddate = date;
                                setState(() {});
                              }
                            },
                            child: Text(
                              selecteddate == null
                                  ? 'Choose Date'
                                  : dateFormat.format(selecteddate!),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.lightmodeprimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Gap(16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/Clock.svg',
                            // ignore: deprecated_member_use
                            color: AppTheme.black,
                          ),
                          Gap(10),
                          Text(
                            'Event Time',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          TextButton(
                            onPressed: () async {
                              TimeOfDay? time = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              // ignore: unnecessary_null_comparison
                              if (time != null) {
                                selectedtime = time;
                                setState(() {});
                              }
                            },
                            child: Text(
                              selectedtime == null
                                  ? 'Choose Time'
                                  : selectedtime!.format(context),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.lightmodeprimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Location',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Gap(5),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.lightmodeprimary),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppTheme.lightmodeprimary,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Image.asset(
                                  "assets/images/location.png",
                                  width: 46,
                                  height: 46,
                                ),
                              ),
                            ),
                            Gap(5),
                            Text(
                              'Choose Event Location',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppTheme.lightmodeprimary,
                              ),
                            ),
                            Spacer(),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: AppTheme.lightmodeprimary,
                            ),
                          ],
                        ),
                      ),
                      Gap(10),
                      DefBottom(
                        onPressed: () {
                          createvent();
                        },
                        labol: 'Add Event',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void createvent() {
    if (!formkey.currentState!.validate()) return;

    if (selecteddate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please choose event date')));
      return;
    }

    if (selectedtime == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please choose event time')));
      return;
    }

    DateTime dateTime = DateTime(
      selecteddate!.year,
      selecteddate!.month,
      selecteddate!.day,
      selectedtime!.hour,
      selectedtime!.minute,
    );

    EventModel event = EventModel(
      categry: selectedcategory,
      title: titlecontroller.text,
      description: descontroller.text,
      dateTime: dateTime, userid: FirebaseAuth.instance.currentUser!.uid,
    );

    FirebaseService.createEvent(event)
        .then((_) {
         // ignore: use_build_context_synchronously
         Navigator.of(context).pop(true);

          UiToat.showsuccess('Create Done');
        })
        .catchError((e) {
          UiToat.showerorr();
        });
  }
}
