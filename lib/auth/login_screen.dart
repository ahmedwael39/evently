import 'package:evently/app_theme.dart';
import 'package:evently/auth/forget_password.dart';
import 'package:evently/auth/register_screen.dart';
import 'package:evently/widget/def_Bottom.dart';
import 'package:evently/widget/def_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();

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
          'Login',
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
            // SizedBox(height: 16),
            Align(
              alignment: AlignmentGeometry.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const ForgetPassword(),
                    ),
                  );
                },
                child: Text('Forget Password?'),
              ),
            ),
            SizedBox(height: 16),
            DefBottom(onPressed: () {}, labol: 'Login'),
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
                        builder: (context) => const RegisterScreen(),
                      ),
                    );
                  },
                  child: Text('Create Account'),
                ),
              ],
            ),
            Center(
              child: Text(
                '----------------------   Or   ---------------------',
                style: TextStyle(
                  color: AppTheme.lightmodeprimary,
                  fontSize: 18,
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              width: 361,
              height: 57.67,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppTheme.lightmodeprimary,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/icons/google.svg'),
                  SizedBox(width: 10),
                  Text(
                    'Login With Google',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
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
