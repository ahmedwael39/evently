import 'package:evently/app_theme.dart';
import 'package:evently/auth/forget_password.dart';
import 'package:evently/auth/register_screen.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/home_screen.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/provider/events_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/ui_utils.dart';
import 'package:evently/widget/default_elevated_button.dart';
import 'package:evently/widget/default_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class LoginScreen extends StatefulWidget {
  static const String routeName = '/login';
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
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text('Login', style: TextStyle(color: AppTheme.primary)),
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

                  DefaultTextFormField(
                    hintText: 'Email',
                    controller: emailcontroller,
                    prefixIconImageName: 'email',
                    validator: (value) {
                      if (value == null || value.length < 5) {
                        return 'Invalid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  DefaultTextFormField(
                    hintText: 'Password',
                    controller: passwordcontroller,
                    prefixIconImageName: 'password',
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return 'Password must be at least 8 characters';
                      }
                      return null;
                    },
                    isPassword: true,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          ForgetPassword.routeName,
                        ),
                        child: Text('Forget Password?'),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  DefaultElevatedButton(
                    label: AppLocalizations.of(context)!.login,
                    onPressed: () async {
                      final eventsProvider = Provider.of<EventsProvider>(
                        context,
                        listen: false,
                      );
                      await eventsProvider.getEvents();
                      login();
                    },
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don’t Have Account ? ',
                        style: Theme.of(context).textTheme.titleMedium,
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
                    style: TextStyle(color: AppTheme.primary, fontSize: 18),
                  ),

                  const SizedBox(height: 16),

                  /// Google Login
                  InkWell(
                    onTap: () async {
                      UserModel? user =
                          await FirebaseService.signInWithGoogle();

                      if (user != null) {
                        final eventsProvider = Provider.of<EventsProvider>(
                          // ignore: use_build_context_synchronously
                          context,
                          listen: false,
                        );
                        Provider.of<UserProvider>(
                          // ignore: use_build_context_synchronously
                          context,
                          listen: false,
                        ).updateCurrentUser(user);
                        await eventsProvider.getEvents();

                        Navigator.pushReplacementNamed(
                          // ignore: use_build_context_synchronously
                          context,
                          HomeScreen.routeName,
                        );
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      height: 58,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.primary),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/google.svg',
                            height: 24,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Login With Google',
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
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
    if (formKey.currentState!.validate()) {
      FirebaseService.login(
            email: emailcontroller.text,
            password: passwordcontroller.text,
          )
          .then((user) {
            Provider.of<UserProvider>(
              // ignore: use_build_context_synchronously
              context,
              listen: false,
            ).updateCurrentUser(user);
            // ignore: use_build_context_synchronously
            Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
          })
          .catchError((error) {
            String? errorMessage;
            if (error is FirebaseAuthException) {
              errorMessage = error.message;
            }
            UIUtils.showErrorMessage(errorMessage);
          });
    }
  }
}
