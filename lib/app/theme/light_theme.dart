import 'package:flutter/material.dart';

class LightTheme {
  static const Color backgroundColorLeft = Color(0xFFF9FAFB);
  static const Color backgroundColorRight = Color(0xFFE5E7EB);
  static const Color mainColor = Color(0xFF7ECA9C);
  static const Color secondColor = Color(0xFFCCFFBD);
  static const Color thirdColor = Color(0xFF1C1427);
  static const Color inputColor = Color(0xFFFFFFFF);
  static const Color buttonColorLeft = Color(0xFF7ECA9C);
  static const Color buttonColorRight = Color(0xFFCCFFBD);
    static const Color colortext = Color(0xFF000000);


  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: backgroundColorRight,
      primaryColor: mainColor,
      colorScheme: const ColorScheme.light(
        primary: mainColor,
        secondary: secondColor,
        background: backgroundColorLeft,
        surface: backgroundColorRight,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(buttonColorLeft),
          foregroundColor: MaterialStateProperty.all(Colors.black),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: thirdColor),
        bodyMedium: TextStyle(color: thirdColor),
        titleLarge: TextStyle(
          color: thirdColor,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }
}
