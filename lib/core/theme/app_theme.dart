import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.lightColor,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.darkColor),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.lightColor,
      primary: AppColors.lightColor,
      secondary: AppColors.darkColor,
      onSecondary: AppColors.darkColor,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.darkColor),
      titleLarge: TextStyle(color: AppColors.darkColor),
      labelLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: AppColors.darkColor,
      ),
      labelMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.darkColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w500,
        color: AppColors.lightColor,
      ),
      bodySmall: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 16.0,
        color: AppColors.darkColor,
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.darkColor,
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.darkColor,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.lightColor),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.darkColor,
      primary: AppColors.darkColor,
      secondary: AppColors.lightColor,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.lightColor),
      titleLarge: TextStyle(color: AppColors.lightColor),
      labelLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: AppColors.lightColor,
      ),
      labelMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.lightColor,
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.lightColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w500,
        color: AppColors.darkColor,
      ),
      bodySmall: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 16.0,
        color: AppColors.lightColor,
      ),
    ),
  );
}
