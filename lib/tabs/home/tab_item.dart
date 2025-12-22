// import 'package:evently/app_theme.dart';
import 'package:evently/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

// ignore: must_be_immutable
class TabItem extends StatelessWidget {
  String labal;
  IconData icon;
  bool isselected;
  Color selectedforground;
  Color unselectedforground;
  Color selectedbackground;

  TabItem({
    super.key,
    required this.labal,
    required this.icon,
    required this.isselected,
    required this.selectedforground,
    required this.selectedbackground,
    required this.unselectedforground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: isselected ? selectedbackground : selectedforground,
        border: isselected ? null : Border.all(color: unselectedforground),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 24,
            color: isselected ? selectedforground : unselectedforground,
          ),
          Gap(8),
          Text(
            labal,
            style: TextStyle(
              color: isselected ? selectedforground : unselectedforground,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
