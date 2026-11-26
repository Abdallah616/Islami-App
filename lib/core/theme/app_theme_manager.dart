import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';

abstract class AppThemeManager {
  static ThemeData getThemeData() => ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBlack,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.primary,
      selectedItemColor: AppColors.white,
      selectedLabelStyle: TextStyle(
        fontFamily: 'Janna',
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      selectedIconTheme: IconThemeData(size: 30),
      showUnselectedLabels: false,
      unselectedIconTheme: IconThemeData(size: 30),
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontFamily: 'Janna',
        fontWeight: FontWeight.bold,
        color: AppColors.secondary,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Janna',
        fontWeight: FontWeight.bold,
        color: AppColors.darkBlack,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Janna',
        fontWeight: FontWeight.bold,
        color: AppColors.darkBlack,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontFamily: 'Janna',
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),
    ),
  );
}
