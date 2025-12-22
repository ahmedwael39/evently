import 'package:evently/app_theme.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/tabs/home/tab_item.dart';
import 'package:evently/widget/def_bottom.dart';
import 'package:evently/widget/def_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

// ignore: must_be_immutable
class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController descontroller = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  int currentindex = 0;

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
      body: Column(
        children: [
          Gap(16),
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16),
            child: Image.asset(
              'assets/images/Meeting.png',
              height: sizescreen.height * 0.23,
              width: double.infinity,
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
                if (currentindex == 0) return;
                currentindex = index;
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
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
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
                  Text(
                    'Description',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  DefTextFormField(
                    controller: descontroller,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Description can not be Empty';
                      }
                      return null;
                    },
                    hinttext: 'Event Description',
                  ),
                  Gap(16),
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
                          await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              Duration(days: 9999999),
                            ),
                            initialEntryMode: DatePickerEntryMode.calendarOnly,
                          );
                        },
                        child: Text(
                          'Choose Date',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.lightmodeprimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(16),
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
                          await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                        },
                        child: Text(
                          'Choose Time',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.lightmodeprimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(16),
                  DefBottom(onPressed: () {}, labol: 'Add Event'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void createvent() {
    if (formkey.currentState!.validate()) {}
  }
}
