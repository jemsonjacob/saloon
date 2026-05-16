import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color.fromARGB(255, 203, 61, 228);
  static const Color secondary = Colors.deepPurple;
  static const Color grey = Colors.grey;
  static const Color black = Colors.black;
  static const Color errorRed = Color(0xFFB3261E);

  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color surfaceColor = Colors.white;

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: primary,
      onPrimary: Colors.white,
      secondary: secondary,
      error: errorRed,
      surface: surfaceColor,
    ),
  );
}
