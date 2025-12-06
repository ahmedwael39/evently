import 'package:flutter/material.dart';

class AppTheme {
  static const lightmodeprimary = Color(0xFF5669FF);
  static const white = Color(0xFFF2FEFF);
  static const darkmodeprimary = Color(0xFF101127);

  static const grey = Color(0xFF7B7B7B);
  static const black = Color(0xFF1C1C1C);
  static const red = Color(0xFFD80027);
  static ThemeData lightmode = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightmodeprimary,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: white,
      unselectedItemColor: white,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
     backgroundColor:  lightmodeprimary,
     foregroundColor:  white,
     shape: CircleBorder(
      side: BorderSide(),
     )
    ),
  );
  static ThemeData darkmode = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: darkmodeprimary,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: white,
      unselectedItemColor: white,
    ),
     floatingActionButtonTheme: FloatingActionButtonThemeData(
     backgroundColor:  darkmodeprimary,
    ),
  );
}
