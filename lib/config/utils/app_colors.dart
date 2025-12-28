import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const appColor = Colors.black;
  static const successColor = Color(0xFF00C853);
  static const errorColor = Color(0xFFEA5455);
  static const cardStackColor = Color(0xFFFEFFFC);
  static const categoryCardColor = Color(0xFFB8C1E0);
  static const sendContainerColor = Color(0xFFFDFDFD);
  static const visitorCardGreyColor = Color(0xFF655F53);
  static const visitorCardSendBorderColor = Color(0xFF1B1B1B);
  static const orangeColor = Color(0xFFFFD7A6);
  static const blueColor = Color(0xFFC2F0FF);
  static const pinkColor = Color(0xFFFFAEAD);
  static const darkPinkColor = Color(0xFFFFC6FF);
  static const yellowColor = Color(0xFFFDFFB6);
  static const darkBlueColor = Color(0xFFA0C4FF);
  static const purpleColor = Color(0xFFBFB3FF);
  static const greenColor = Color(0xFFCBFFBF);
  static const greyColor = Color(0xFFEAEAEA);
  static const greenDisabledColor = Color(0xFFD5FCD6);
  static const pinkDisabledColor = Color(0xFFFFC1CC);
}

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: const Color(0xFFEAEAEA), //screen bg
    secondaryContainer: const Color(0xFF222E44), // service pill
    surfaceContainer: const Color(0xFFFEFFFC),
    primaryContainer: const Color(0xFFFFFFFF), //screen fg
    primary: const Color(0xFF1B1B1B), //text primary
    secondary: const Color(0xFF595959), //text secondary
    tertiary: Colors.grey.shade500, //text-field icons
    outline: const Color(0xFFE5E5EA), //dividers-borders
    shadow: const Color(0xFFEBEBEB), // bg shadow
    scrim: const Color(0xFFFEFFFC), // light-mode white
    surfaceTint: const Color(0xFFEAEAEA), // more-nav active-indicator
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
