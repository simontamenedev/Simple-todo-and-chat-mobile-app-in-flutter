import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,

    colorScheme: ColorScheme.light(
      primary: const Color(0xFF0088CC),
      onPrimary: Colors.black,
      secondary: const Color(0xFF00A884),
    ),

    scaffoldBackgroundColor: Colors.white,

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0088CC),
      foregroundColor: Colors.white,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0088CC),
        foregroundColor: Colors.white,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    colorScheme: const ColorScheme.dark(
      primary: Color.fromARGB(255, 5, 26, 36),
      onPrimary: Colors.white,
      secondary: Color.fromARGB(255, 16, 64, 104),
      surface: Color(0xFF0F1C2E),
    ),

    scaffoldBackgroundColor: const Color.fromARGB(255, 9, 1, 57),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 211, 126, 6),
      foregroundColor: Colors.white,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(255, 203, 171, 7),
        foregroundColor: Colors.white,
      ),
    ),
  );
}
