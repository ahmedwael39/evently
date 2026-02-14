import 'package:evently/app_theme.dart';
import 'package:evently/provider/user_provider.dart';

import 'package:evently/tabs/home/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../models/category_model.dart';

// ignore: must_be_immutable
class HomeHeader extends StatefulWidget {
  void Function(CategoryModel?) filterevent;
  HomeHeader({super.key, required this.filterevent});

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
            Gap(20),
            Text(
              Provider.of<UserProvider>(context).currentuser!.name,
              style: TextStyle(
                color: AppTheme.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Gap(30),
            DefaultTabController(
              length: CategoryModel.categories.length + 1,
              child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 10),
                physics: BouncingScrollPhysics(),
                onTap: (index) {
                  if (currentindex == index) return;
                  currentindex = index;
                  CategoryModel? selectedcategory = currentindex == 0
                      ? null
                      : CategoryModel.categories[currentindex - 1];
                  widget.filterevent(selectedcategory);
                  setState(() {});
                },
                tabs: [
                  TabItem(
                    labal: 'All',
                    icon: Icons.all_inbox,
                    isselected: currentindex == 0,
                    selectedforground: AppTheme.lightmodeprimary,
                    selectedbackground: AppTheme.white,
                    unselectedforground: AppTheme.white,
                  ),
                  ...CategoryModel.categories.map(
                    (category) => TabItem(
                      labal: category.name,
                      icon: category.icon,
                      isselected:
                          currentindex ==
                          CategoryModel.categories.indexOf(category) + 1,
                      selectedforground: AppTheme.lightmodeprimary,
                      selectedbackground: AppTheme.white,
                      unselectedforground: AppTheme.white,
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
