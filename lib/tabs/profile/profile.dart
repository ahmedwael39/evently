import 'package:evently/app_theme.dart';
import 'package:evently/auth/login_screen.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/tabs/profile/profile_header.dart';
import 'package:evently/widget/def_bottom.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    List<Language> language = [
      Language(code: 'en', name: 'English'),
      Language(code: 'ar', name: 'Arabic'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        ProfileHeader(),
        Gap(24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Language',
                    style: TextStyle(
                      color: AppTheme.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    // width: 140,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.lightmodeprimary),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: DropdownButton(
                      value: 'en',
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      items: language
                          .map(
                            (lang) => DropdownMenuItem(
                              value: lang.code,
                              child: Text(
                                lang.name,
                                style: TextStyle(
                                  color: AppTheme.lightmodeprimary,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        // ignore: avoid_print
                        print(value);
                      },
                      underline: SizedBox(),
                      iconEnabledColor: AppTheme.lightmodeprimary,
                      // isExpanded: true,
                    ),
                  ),
                ],
              ),

              Gap(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Theme',
                    style: TextStyle(
                      color: AppTheme.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Switch(
                    value: true,
                    onChanged: (bool value) {},
                    activeTrackColor: AppTheme.lightmodeprimary,
                  ),
                ],
              ),
            ],
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: DefBottom(
            onPressed: () {
              FirebaseService.signout().then((user) {
                Navigator.pushReplacement(
                  // ignore: use_build_context_synchronously
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const LoginScreen(),
                  ),
                ).then((_) {
                  Provider.of<UserProvider>(
                    listen: false,
                  // ignore: use_build_context_synchronously
                    context,
                  ).updateuser(null);
                });
              });
            },
            labol: 'Log Out',
            backgroundColor: Color(0xffFF5659),
          ),
        ),
        Gap(15),
      ],
    );
  }
}

class Language {
  String code;
  String name;
  Language({required this.code, required this.name});
}
