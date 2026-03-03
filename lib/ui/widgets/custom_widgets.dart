import 'package:flutter/material.dart';

class CustomWidgets {
  static ThemeData themeData() {
    ThemeData lightTheme = ThemeData(
      brightness: Brightness.light,
      primaryColor: Color(0xFF0F766E),
      scaffoldBackgroundColor: Color(0xFFF9FAFB),

      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF0F766E),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),

      cardColor: Colors.white,

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor:Colors.white,
        foregroundColor: Colors.black,
      ),

      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontFamily: "Fraunces",
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color(0xFF111827),
        ),
        headlineMedium: TextStyle(
          fontFamily: "Fruances",
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF111827),
        ),
        headlineSmall: TextStyle(
          fontFamily: "Fruances",
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF111827),
        ),
        bodyMedium: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
        bodySmall: TextStyle(fontSize: 10, color: Color(0xFFA8AEBB))
      ),

      dividerColor: Color(0xFFE5E7EB),
    );
    return lightTheme;
  }
}
