import 'package:evently/app_theme.dart';
import 'package:evently/widget/default_elevated_button.dart';
import 'package:evently/widget/default_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatefulWidget {
  static const String routeName = '/forget-password';
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> passwordReset() async {
    try {
      await FirebaseAuth.instance
          .sendPasswordResetEmail(email: _emailController.text.trim());

        showDialog(
          // ignore: use_build_context_synchronously
          context: context,
          builder: (context) => AlertDialog(
            content: Text('Password reset link sent! Check your email'),
          ),
        );

    } on FirebaseAuthException catch (e) {
  String message;

  if (e.code == 'user-not-found') {
    message = 'This email is not registered';
  } else if (e.code == 'invalid-email') {
    message = 'Invalid email address';
  } else {
    message = e.message.toString();
  }

  showDialog(
    // ignore: use_build_context_synchronously
    context: context,
    builder: (context) => AlertDialog(
      content: Text(message),
    ),
  );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        centerTitle: true,
        title: Text(
          'Forget Password',
          style: TextStyle(color: AppTheme.primary),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Image.asset('assets/images/change-setting.png'),
            SizedBox(height: 16),
            DefaultTextFormField(
              hintText: 'Email',
              prefixIconImageName: 'email',
              controller: _emailController,
            ),
            SizedBox(height: 16),
            DefaultElevatedButton(
              onPressed: passwordReset,
              label: 'Reset Password',
            ),
          ],
        ),
      ),
    );
  }
}
