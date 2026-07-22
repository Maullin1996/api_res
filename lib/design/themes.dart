import 'package:flutter/material.dart';
import 'package:flutter_api_homework/design/app_colors.dart';


class AppThemes {
  AppThemes._();
  static ThemeData defaultTheme =
      ThemeData(
        primaryColor: AppColors.brandPrimaryColor,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: AppColors.brandLightColor
          ),
          labelSmall: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.brandLightColor
          )
        )
        );
  
}
