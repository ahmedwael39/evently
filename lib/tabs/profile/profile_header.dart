import 'package:evently/app_theme.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 33, horizontal: 16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.lightmodeprimary,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Image.asset('assets/images/logo.png', width: 124, height: 124),
            Gap(16),
            Column(
              children: [
                Text(
                  Provider.of<UserProvider>(context).currentuser!.name,
                  style: TextStyle(
                    color: AppTheme.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Gap(10),
                Text(
                   Provider.of<UserProvider>(context).currentuser!.email,
                  style: TextStyle(
                    color: AppTheme.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
