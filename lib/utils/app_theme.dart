import 'package:events_app/utils/app_styles.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme=ThemeData(
    scaffoldBackgroundColor: AppColors.lightBGColor,
        bottomNavigationBarTheme:
        BottomNavigationBarThemeData(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.lightBGColor,
          selectedItemColor: AppColors.mainLightColor,
          unselectedItemColor: AppColors.lightGreyColor,
          selectedLabelStyle: AppStyles.regular14mainLightColor,
          unselectedLabelStyle: AppStyles.regular14Grey
        ),
        textTheme: TextTheme(
          headlineLarge: AppStyles.semi20Black,
              bodyLarge: AppStyles.regular14Grey,
          headlineMedium: AppStyles.medium16Black,
          labelMedium: AppStyles.medium16mainColor,
          labelSmall: AppStyles.medium18MainColor,
          labelLarge: AppStyles.semi14MainLightColor,
          bodySmall: AppStyles.medium14Black,
          titleLarge: AppStyles.regular14mainLightColor,
          titleMedium: AppStyles.medium14Black,
          titleSmall: AppStyles.medium14Black

        ),
    dividerColor: AppColors.mainLightColor,
    floatingActionButtonTheme:
    FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainLightColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(50)
      )
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      iconTheme: IconThemeData(),
    )
  );
  static ThemeData darkTheme=ThemeData(
    scaffoldBackgroundColor: AppColors.darkBGColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.darkBGColor,
      selectedItemColor: AppColors.mainDarkColor,
      unselectedItemColor: AppColors.lightGreyColor,
      selectedLabelStyle: AppStyles.regular14mainDarkColor,
    ),
    textTheme: TextTheme(
      headlineLarge: AppStyles.semi20White,
      bodyLarge: AppStyles.regular14Grey,
      headlineMedium: AppStyles.medium16White,
      headlineSmall: AppStyles.semi24White,
      labelMedium: AppStyles.medium18mainDarkColor,
      labelSmall: AppStyles.medium16mainDarkColor,
      labelLarge: AppStyles.semi14mainDarkColor,
      bodyMedium: AppStyles.semi16MainDark,
      bodySmall: AppStyles.medium14White,
      titleLarge: AppStyles.regular14mainDarkColor,
      titleMedium:  AppStyles.medium14White,
        titleSmall: AppStyles.regular14WhiteDark

    ),
    dividerColor: AppColors.mainDarkColor,
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.mainDarkColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(50)
      )
    ),
      appBarTheme: AppBarThemeData(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: IconThemeData()
      )
  );
}