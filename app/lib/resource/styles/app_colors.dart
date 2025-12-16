// ignore_for_file: avoid_hard_coded_colors

import 'package:flutter/material.dart';

import '../../app.dart';

class AppColors {
  const AppColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.tertiaryColor,
    required this.textFadedColor,
    required this.lighterColor,
    required this.textPrimary,
    required this.linear1,
    required this.linear2,
  });

  static late AppColors current;

  final Color primaryColor;
  final Color secondaryColor;
  final Color tertiaryColor;
  final Color textFadedColor;
  final Color textPrimary;
  final Color lighterColor;

  //Shadows
  final BoxShadow linear1;
  final BoxShadow linear2;

  static final lightModeAppColor = AppColors(
    primaryColor: AppBasicColors.light.primaryColor,
    secondaryColor: AppBasicColors.light.secondaryColor,
    tertiaryColor: AppBasicColors.light.tertiaryColor,
    textFadedColor: AppBasicColors.light.textFadedColor,
    lighterColor: AppBasicColors.light.lighterColor,
    textPrimary: AppBasicColors.light.whiteColor,
    linear1: BoxShadow(
      offset: const Offset(0, -4),
      blurRadius: 15.6,
      spreadRadius: 0,
      color: Colors.black.withOpacity(0.05),
    ),
    linear2: BoxShadow(
      offset: const Offset(0, 1),
      blurRadius: 8,
      spreadRadius: 1,
      color: Colors.black.withOpacity(0.02),
    ),
  );

  static AppColors of(BuildContext context) {
    final appColor = Theme.of(context).appColor;

    current = appColor;

    return current;
  }
}
