import 'package:evently/app_theme.dart';
import 'package:evently/widget/def_Bottom.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0.0,
        centerTitle: true,
        title: Text(
          'Forget Password',
          style: TextStyle(color: AppTheme.lightmodeprimary),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Image.asset('assets/images/change-setting.png'),
            SizedBox(height: 16),
            DefBottom(onPressed: () {}, labol: 'Reset Password'),
          ],
        ),
      ),
    );
  }
}
