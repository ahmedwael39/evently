import 'package:evently/app_theme.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of<UserProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadiusDirectional.only(
          bottomStart: Radius.circular(64),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            ClipOval(
              child: Image.asset(
                'assets/images/profile.png',
                height: MediaQuery.sizeOf(context).height * 0.12,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // ignore: dead_null_aware_expression
                  userProvider.currentUser!.name ?? 'Guest',
                  style: textTheme.headlineSmall,
                ),
                SizedBox(height: 10),
                Text(
                  // ignore: dead_null_aware_expression
                  userProvider.currentUser!.email ?? 'No email',
                  style: textTheme.titleMedium!.copyWith(color: AppTheme.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
