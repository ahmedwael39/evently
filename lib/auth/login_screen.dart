import 'package:evently/app_theme.dart';
import 'package:evently/auth/forget_password.dart';
import 'package:evently/auth/register_screen.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/home_screen.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/widget/def_Bottom.dart';
import 'package:evently/widget/def_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Login',
          style: TextStyle(color: AppTheme.lightmodeprimary),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  Image.asset(
                    'assets/icons/Logo1.png',
                    width: 230,
                    height: 230,
                  ),
                  const SizedBox(height: 25),

                  /// Email
                  DefTextFormField(
                    controller: emailcontroller,
                    prefiexiconname: 'email',
                    hinttext: 'Email',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      }
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  /// Password
                  DefTextFormField(
                    controller: passwordcontroller,
                    prefiexiconname: 'password',
                    hinttext: 'Password',
                    obscureText: isPassword,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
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

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ForgetPassword(),
                          ),
                        );
                      },
                      child: const Text('Forget Password?'),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// Login Button
                  DefBottom(
                    labol: 'Login',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        login();
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Don’t Have Account ? ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextButton(
                        style: ButtonStyle(
                          padding: WidgetStateProperty.all(EdgeInsets.zero),
                          minimumSize: WidgetStateProperty.all(Size.zero),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RegisterScreen(),
                            ),
                          );
                        },
                        child: const Text('Create Account'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '----------------------   Or   ---------------------',
                    style: TextStyle(
                      color: AppTheme.lightmodeprimary,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// Google Login
                  Container(
                    width: double.infinity,
                    height: 58,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.lightmodeprimary),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assets/icons/google.svg', height: 24),
                        const SizedBox(width: 10),
                        const Text(
                          'Login With Google',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void login() {
    FirebaseService.login(
          email: emailcontroller.text.trim(),
          password: passwordcontroller.text.trim(),
        )
        .then((user) {
          Provider.of<UserProvider>(
            listen: false,
            // ignore: use_build_context_synchronously
            context).updateuser(user);
          Navigator.pushReplacement(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        })
        .catchError((error) {
          // ignore: use_build_context_synchronously
          ScaffoldMessenger.of(
            // ignore: use_build_context_synchronously
            context,
          ).showSnackBar(SnackBar(content: Text(error.toString())));
        });
  }
}
