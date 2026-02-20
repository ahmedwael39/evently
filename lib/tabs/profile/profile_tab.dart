import 'package:evently/app_theme.dart';
import 'package:evently/auth/login_screen.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/settings_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/tabs/profile/profile_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  List<Language> languages = [
    Language(code: 'en', name: 'English'),
    Language(code: 'ar', name: 'العربية'),
  ];

  ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileHeader(),
                  SizedBox(height: 24),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Language',
                                style: textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: settingsProvider.isDark
                                      ? AppTheme.white
                                      : AppTheme.black,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppTheme.primary),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: DropdownButton(
                                  value: settingsProvider.languageCode,
                                  items: languages
                                      .map(
                                        (language) => DropdownMenuItem(
                                          value: language.code,
                                          child: Text(
                                            language.name,
                                            style: textTheme.titleLarge!.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppTheme.primary,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (languageCode) {
                                    if (languageCode == null) return;
                                    settingsProvider.changeLanguage(languageCode);
                                  },
                                  borderRadius: BorderRadius.circular(16),
                                  underline: SizedBox(),
                                  iconEnabledColor: AppTheme.primary,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Dark Theme',
                                style: textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: settingsProvider.isDark
                                      ? AppTheme.white
                                      : AppTheme.black,
                                ),
                              ),
                              Switch(
                                value: settingsProvider.isDark,
                                onChanged: (isDark) {
                                  settingsProvider.changeTheme(
                                    isDark ? ThemeMode.dark : ThemeMode.light,
                                  );
                                },
                                activeTrackColor: AppTheme.primary,
                              ),
                            ],
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {
                              FirebaseService.logout().then((_) {
                                if (context.mounted) {
                                  Provider.of<UserProvider>(context, listen: false)
                                      .updateCurrentUser(null);
                                  Navigator.of(context)
                                      .pushReplacementNamed(LoginScreen.routeName);
                                }
                              });
                            },
                            child: Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(bottom: 16),
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppTheme.primary,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.logout, size: 24, color: AppTheme.white),
                                  SizedBox(width: 8),
                                  Text(
                                    AppLocalizations.of(context)!.logout,
                                    style: textTheme.titleLarge,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => showDeleteBottomSheet(context),
                            child: Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(bottom: 30),
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppTheme.red,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.delete, size: 24, color: AppTheme.white),
                                  SizedBox(width: 8),
                                  Text(
                                    AppLocalizations.of(context)!.deleteAccount,
                                    style: textTheme.titleLarge,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showDeleteBottomSheet(BuildContext outerContext) {
    showModalBottomSheet(
      context: outerContext,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(outerContext).height * 0.35,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
          bottom: Radius.circular(25),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Delete",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              const Text(
                "Are you sure you want to delete your account?",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                      ),
                      onPressed: () => Navigator.pop(sheetContext),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.red,
                      ),
                      onPressed: () async {
                        Navigator.pop(sheetContext);
                        await FirebaseService.deleteAccount();
                        if (outerContext.mounted) {
                          Provider.of<UserProvider>(outerContext, listen: false)
                              .updateCurrentUser(null);
                          Navigator.of(outerContext)
                              .pushReplacementNamed(LoginScreen.routeName);
                        }
                      },
                      child: const Text(
                        "Delete",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class Language {
  String code;
  String name;

  Language({required this.code, required this.name});
}
