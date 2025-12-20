import 'package:flutter/material.dart';

class AppTheme {
  static const lightmodeprimary = Color(0xFF5669FF);
  static const white = Color(0xFFF2FEFF);
  static const darkmodeprimary = Color(0xFF101127);

  static const grey = Color(0xFF7B7B7B);
  static const black = Color(0xFF1C1C1C);
  static const red = Color(0xFFD80027);
  static ThemeData lightmode = ThemeData(
    scaffoldBackgroundColor: white,
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: lightmodeprimary,
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
          decoration: TextDecoration.underline,
           decorationThickness: 3
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: lightmodeprimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightmodeprimary,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: white,
      unselectedItemColor: white,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: lightmodeprimary,
      foregroundColor: white,
      shape: CircleBorder(side: BorderSide()),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: grey,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: lightmodeprimary),
        borderRadius: BorderRadius.circular(16),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: red),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: lightmodeprimary),
        borderRadius: BorderRadius.circular(16),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: red),
        borderRadius: BorderRadius.circular(16),
      ),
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
      backgroundColor: darkmodeprimary,
    ),
  );
}
