import 'package:flutter/material.dart';

import '../gen/colors.gen.dart';



final class CustomTheme {
  CustomTheme._();
  static const MaterialColor kToDark = MaterialColor(
    0xFF02537B, 
    <int, Color>{
      50: Color(0xFF02537B), //10%
      100: Color(0xFF02537B), //20%
      200: Color(0xFF02537B), //30%
      300: Color(0xFF02537B), //40%
      400: Color(0xFF02537B), //50%
      500: Color(0xFF02537B), //60%
      600: Color(0xFF02537B), //70%
      700: Color(0xFF02537B), //80%
      800: Color(0xFF02537B), //80%
      900: Color(0xFF02537B), //80%
    },
  );
  static ThemeData get mainTheme {
    return ThemeData(
        primaryColor: AppColors.c02537B,
        primarySwatch: CustomTheme.kToDark,
        scaffoldBackgroundColor: AppColors.scaffoldColor,
        useMaterial3: true);
  }
}
