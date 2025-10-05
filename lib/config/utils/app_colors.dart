import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const appColor = Colors.black;
  static const successColor = Color(0xFF00C853);
  static const navColor = Color(0xFFE7FEDF);
  static const navItemColor = Color(0xFF666779);
  static const errorColor = Color(0xFFEA5455);
  static const borderColor = Color(0xFFEBEBEB);
  static const cardColorPrimary = Color(0xFFFFBE59);
  static const cardColorPrimarySub = Color(0xFFFFCC85);
  static const cardColorSecondary = Color(0xFFA9CCFF);
  static const cardColorSecondarySub = Color(0xFFC0DAFD);
  static const cardColorTertiary = Color(0xFFFDA0FF);
  static const cardColorTertiarySub = Color(0xFFD985DA);
}

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: Color(0xFFF4F6F6), //screen bg
    primaryContainer: Color(0xFFFFFFFF), //screen fg
    primary: Colors.black, //text primary
    secondary: Colors.grey.shade700, //text secondary
    tertiary: Colors.grey.shade500, //text-field icons
    outline: Colors.grey.shade100, //dividers
    shadow: const Color(0xFFEBEBEB),
  ),
);

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: Colors.black,
    primaryContainer: const Color(0xFF1C1C1E),
    primary: Colors.grey.shade400,
    secondary: Colors.white54,
    tertiary: Colors.black,
    outline: Colors.white54,
    shadow: const Color(0xFFEBEBEB),
  ),
);
