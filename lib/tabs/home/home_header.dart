import 'package:evently/app_theme.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/provider/events_provider.dart';
import 'package:evently/provider/settings_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/tabs/home/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    EventsProvider eventsProvider = Provider.of<EventsProvider>(context);
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsetsDirectional.only(start: 16, bottom: 16),
      decoration: BoxDecoration(
        color: settingsProvider.isDark
            ? AppTheme.backgroundDark
            : AppTheme.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Welcome Back ✨', style: textTheme.titleSmall),
                IconButton(
                  onPressed: () async {
                    await eventsProvider.getEvents();
                  },
                  icon: Icon(Icons.refresh),
                  color: AppTheme.backgroundLight,
                ),
              ],
            ),

            Text(
              Provider.of<UserProvider>(context).currentUser!.name,
              style: textTheme.headlineSmall,
            ),
            SizedBox(height: 16),
            DefaultTabController(
              length: CategoryModel.categories.length + 1,
              child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 10),
                onTap: (index) {
                  if (currentIndex == index) return;
                  currentIndex = index;
                  CategoryModel? selectedCategory = currentIndex == 0
                      ? null
                      : CategoryModel.categories[currentIndex - 1];
                  eventsProvider.filterEvents(selectedCategory);
                  setState(() {});
                },
                tabs: [
                  TabItem(
                    label: 'All',
                    icon: Icons.ac_unit_outlined,
                    isSelected: currentIndex == 0,
                    selectedForegroundColor: settingsProvider.isDark
                        ? AppTheme.white
                        : AppTheme.primary,
                    unselectedForegroundColor: AppTheme.white,
                    selectedBackgroundColor: settingsProvider.isDark
                        ? AppTheme.primary
                        : AppTheme.white,
                  ),
                  ...CategoryModel.categories.map(
                    (category) => TabItem(
                      label: category.name,
                      icon: category.icon,
                      isSelected:
                          currentIndex ==
                          CategoryModel.categories.indexOf(category) + 1,
                      selectedForegroundColor: settingsProvider.isDark
                          ? AppTheme.white
                          : AppTheme.primary,
                      unselectedForegroundColor: AppTheme.white,
                      selectedBackgroundColor: settingsProvider.isDark
                          ? AppTheme.primary
                          : AppTheme.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
