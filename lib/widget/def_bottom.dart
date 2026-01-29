import 'package:evently/app_theme.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class DefBottom extends StatelessWidget {
  DefBottom({super.key, this.labol, this.onPressed,this.backgroundColor});
  String? labol;
  Color? backgroundColor;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
         
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        fixedSize: Size(MediaQuery.sizeOf(context).width, 56),
      ),
      child: Text(
        '$labol',
        style: TextStyle(
          color: AppTheme.white,
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
