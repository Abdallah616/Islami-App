import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';

abstract class AppThemeManager {
  static final TextTheme _textTheme = TextTheme(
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
    headlineMedium: TextStyle(
      fontFamily: 'Janna',
      fontWeight: FontWeight.bold,
      fontSize: 36,
      color: AppColors.white,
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
    bodyLarge: TextStyle(
      fontFamily: 'Janna',
      fontWeight: FontWeight.bold,
      color: AppColors.darkBlack,
    ),
  );

  static ThemeData getThemeData() => ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkBlack,
    appBarTheme: AppBarThemeData(
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Janna',
        fontWeight: FontWeight.bold,
        fontSize: 20,
        color: AppColors.primary,
      ),
      iconTheme: IconThemeData(color: AppColors.primary),
    ),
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
    tabBarTheme: TabBarThemeData(
      indicatorSize: .tab,
      dividerColor: Colors.transparent,
      indicator: BoxDecoration(
        color: AppColors.primary,
        borderRadius: .circular(12),
      ),
      labelColor: AppColors.darkBlack,
      unselectedLabelColor: AppColors.white,
      labelStyle: _textTheme.titleMedium,
      unselectedLabelStyle: _textTheme.titleMedium,
    ),
    textTheme: _textTheme,
  );
}
