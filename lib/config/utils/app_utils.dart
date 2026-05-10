import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'app_colors.dart';
import 'package:intl/intl.dart' hide TextDirection;

abstract class AppUtils {
  static showToast(
    BuildContext context,
    ColorScheme colorScheme,
    String title,
    String description,
    bool isError,
  ) {
    toastification.show(
      context: context,
      type: isError ? ToastificationType.error : ToastificationType.success,
      style: ToastificationStyle.minimal,
      animationDuration: const Duration(milliseconds: 700),
      autoCloseDuration: const Duration(seconds: 3),
      title: Text(
        title,
        style: TextStyle(
          fontFamily: 'PoppinsMedium',
          color: colorScheme.primary,
          fontSize: screenWidth * 0.035,
        ),
      ),
      description: Text(
        description,
        style: TextStyle(
          fontFamily: 'PoppinsRegular',
          color: colorScheme.secondary,
          fontSize: screenWidth * 0.03,
        ),
      ),
      alignment: Alignment.topRight,
      direction: TextDirection.ltr,
      icon: isError
          ? Icon(
              Icons.cancel_outlined,
              color: AppColors.errorColor,
              size: screenWidth * 0.06,
            )
          : Icon(
              Icons.check_circle_outline_outlined,
              color: AppColors.successColor,
              size: screenWidth * 0.06,
            ),
      primaryColor: isError ? AppColors.errorColor : AppColors.successColor,
      backgroundColor: colorScheme.surface,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.02,
        vertical: screenHeight * 0.02,
      ),
      margin: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenHeight * 0.01,
      ),
      borderRadius: BorderRadius.circular(8.0),
      boxShadow: [
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.1),
          blurRadius: 8.0,
          offset: const Offset(0, 2),
          spreadRadius: 0,
        ),
        BoxShadow(
          color: colorScheme.shadow.withValues(alpha: 0.05),
          blurRadius: 16.0,
          offset: const Offset(0, 4),
          spreadRadius: 0,
        ),
        BoxShadow(
          color: colorScheme.primary.withValues(alpha: 0.08),
          blurRadius: 24.0,
          offset: const Offset(0, 8),
          spreadRadius: 0,
        ),
      ],
      closeOnClick: false,
      pauseOnHover: true,
      dragToClose: true,
    );
  }

  static String formatDate(String dateString) {
    final DateTime date = DateTime.parse(dateString);
    return DateFormat('d MMMM, yyyy').format(date);
  }

  static String getCurrentDate() {
    return formatDateTime(DateTime.now());
  }

  static String formatDateTime(DateTime date) {
    final day = date.day;
    final month = DateFormat('MMMM').format(date);
    final year = date.year;

    String getDaySuffix(int day) {
      if (day >= 11 && day <= 13) {
        return 'th';
      }
      switch (day % 10) {
        case 1:
          return 'st';
        case 2:
          return 'nd';
        case 3:
          return 'rd';
        default:
          return 'th';
      }
    }

    final suffix = getDaySuffix(day);
    return '$day$suffix $month $year';
  }
}
