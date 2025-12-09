import 'package:evently/app_theme.dart';
import 'package:evently/auth/login_screen.dart';
import 'package:evently/widget/def_Bottom.dart';
import 'package:evently/widget/def_text_form_field.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();

  TextEditingController passwordcontroller = TextEditingController();

  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0.0,
        centerTitle: true,
        title: Text(
          'Register',
          style: TextStyle(color: AppTheme.lightmodeprimary),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 50),
            Image.asset('assets/icons/Logo1.png', width: 230, height: 230),
            SizedBox(height: 25),
            DefTextFormField(
              controller: namecontroller,
              prefiexiconname: 'name',
              hinttext: 'Name',
            ),
            SizedBox(height: 16),
            DefTextFormField(
              controller: emailcontroller,
              prefiexiconname: 'email',
              hinttext: 'Email',
            ),
            SizedBox(height: 16),
            DefTextFormField(
              obscureText: isPassword,
              controller: passwordcontroller,
              prefiexiconname: 'password',
              hinttext: 'Password',
              suffixIcon: IconButton(
                icon: Icon(
                  isPassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    isPassword = !isPassword;
                  });
                },
              ),
            ),
            SizedBox(height: 16),
            DefTextFormField(
              obscureText: isPassword,
              controller: passwordcontroller,
              prefiexiconname: 'password',
              hinttext: 'Re Password',
              suffixIcon: IconButton(
                icon: Icon(
                  isPassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    isPassword = !isPassword;
                  });
                },
              ),
            ),
            SizedBox(height: 16),
            DefBottom(onPressed: () {}, labol: 'Create Account'),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Don’t Have Account ? ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                TextButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all(EdgeInsets.zero),
                    minimumSize: WidgetStateProperty.all(Size(0, 0)),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: Text('Login'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
