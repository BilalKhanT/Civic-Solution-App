import 'package:flutter/material.dart';
import '../../config/utils/color/app_colors.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _themeData = lightMode;
  // sharedPrefs.isDarkMode ? darkMode : lightMode;

  ThemeData get themeData => _themeData;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    } else {
      themeData = lightMode;
    }
  }

  bool get isDarkMode => _themeData == darkMode;
}
