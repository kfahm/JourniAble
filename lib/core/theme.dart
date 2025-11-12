import 'package:flutter/material.dart';

class JourniAbleTheme {
  static final Color mainBlue = Color(0xFF449EAE);
  static final Color mainOrange = Colors.orangeAccent;

  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: mainBlue),
    fontFamily: 'Poppins', // (optional: use a consistent font)
    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontSize: 16),
      titleLarge: TextStyle(fontWeight: FontWeight.bold),
    ),
  );
}
