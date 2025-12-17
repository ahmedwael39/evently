import 'package:evently/app_theme.dart';

import 'package:evently/tabs/home/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../models/category_model.dart';


class HomeHeader extends StatefulWidget {
   const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  int currentindex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16, bottom: 16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.lightmodeprimary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(30),
            Text(
              'Welcome Back ✨',
              style: TextStyle(color: AppTheme.white, fontSize: 16),
            ),
            Text(
              'User Name',
              style: TextStyle(
                color: AppTheme.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Gap(50),
            DefaultTabController(
              length: CategoryModel.categories.length + 1,
              child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                padding: EdgeInsets.only(right: 10),
                physics: BouncingScrollPhysics(),
                onTap: (index) {
                  if (currentindex == index) return;
                  currentindex = index;
                  setState(() {});
                },
                tabs: [
                  TabItem(
                    labal: 'All',
                    icon: Icons.all_inbox,
                    isselected: currentindex==0,
                    selectedforground: AppTheme.white,
                    selectedbackground: AppTheme.lightmodeprimary,
                    unselectedforground: AppTheme.lightmodeprimary,
                  ),
                  ...CategoryModel.categories.map(
                    (category) => TabItem(
                      labal: category.name,
                      icon: category.icon,
                      isselected: currentindex==  CategoryModel.categories.indexOf(category)+1,
                      selectedforground: AppTheme.white,
                      selectedbackground: AppTheme.lightmodeprimary,
                      unselectedforground: AppTheme.lightmodeprimary,
                    ),
                  ),
                ],
                // TabItem(
                //   labal: 'All',
                //   icon: Icons.sports,
                //   isselected: true,
                //   selectedforground: AppTheme.white,
                //   selectedbackground: AppTheme.lightmodeprimary,
                //   unselectedforground: AppTheme.lightmodeprimary,
                // ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
