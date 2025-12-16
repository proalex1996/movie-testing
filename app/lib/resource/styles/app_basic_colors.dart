import 'package:flutter/material.dart';

class AppBasicColors {
  final Color primaryColor;
  final Color secondaryColor;
  final Color tertiaryColor;
  final Color textFadedColor;
  final Color lighterColor;
  final Color whiteColor;

  AppBasicColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.tertiaryColor,
    required this.textFadedColor,
    required this.lighterColor,
    required this.whiteColor,
  });

  static AppBasicColors light = AppBasicColors(
    primaryColor: const Color(0xFFEB2F3D),
    secondaryColor: const Color(0xFF41403E),
    tertiaryColor: const Color(0xFF121011),
    textFadedColor: const Color(0xFF939392),
    lighterColor: const Color(0xFFC8C9D7),
    whiteColor: const Color(0xFFFFFFFF),
  );

  static AppBasicColors dark = AppBasicColors(
    primaryColor: const Color(0xFFEB2F3D),
    secondaryColor: const Color(0xFF41403E),
    tertiaryColor: const Color(0xFF121011),
    textFadedColor: const Color(0xFF939392),
    lighterColor: const Color(0xFFC8C9D7),
    whiteColor: const Color(0xFFFFFFFF),
  );
}
