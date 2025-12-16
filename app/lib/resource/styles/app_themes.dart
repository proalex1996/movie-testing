import 'package:flutter/material.dart';

import '../../app.dart';

/// define custom themes here

enum AppThemeType { light, dark }

extension ThemeDataExtensions on ThemeData {
  static final Map<AppThemeType, AppColors> _appColorMap = {};

  void addAppColor(AppThemeType type, AppColors appColor) {
    _appColorMap[type] = appColor;
  }

  AppColors get appColor {
    return _appColorMap[AppThemeSetting.currentAppThemeType] ??
        AppColors.lightModeAppColor;
  }
}

class AppThemeSetting {
  const AppThemeSetting._();
  static late AppThemeType currentAppThemeType = AppThemeType.light;

  static ThemeData lightTheme(String fontFamily) => ThemeData(
        brightness: Brightness.light,
        splashColor: Colors.transparent,
        fontFamily: fontFamily,
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Colors.transparent,
        ),
      )..addAppColor(
          AppThemeType.light,
          AppColors.lightModeAppColor,
        );

  static ThemeData darkTheme(String fontFamily) => ThemeData(
        brightness: Brightness.dark,
        splashColor: Colors.transparent,
        fontFamily: fontFamily,
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Colors.transparent,
        ),
      )..addAppColor(
          AppThemeType.dark,
          AppColors.lightModeAppColor,
        );
}
