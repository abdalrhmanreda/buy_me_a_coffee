import 'package:flutter/material.dart';
import '../../config/colors/app_colors.dart';
import '../constants/app_durations.dart';

class SnackbarHelper {
  static void showSuccessSnackbar(
    BuildContext context,
    String message, {
    Duration duration = AppDurations.snackbarShort,
  }) {
    _showSnackbar(context, message, AppColors.kSuccessColor, duration);
  }

  static void showErrorSnackbar(
    BuildContext context,
    String message, {
    Duration duration = AppDurations.snackbarLong,
  }) {
    _showSnackbar(context, message, AppColors.kErrorColor, duration);
  }

  static void showInfoSnackbar(
    BuildContext context,
    String message, {
    Duration duration = AppDurations.snackbarShort,
  }) {
    _showSnackbar(context, message, AppColors.kInfoColor, duration);
  }

  static void showWarningSnackbar(
    BuildContext context,
    String message, {
    Duration duration = AppDurations.snackbarLong,
  }) {
    _showSnackbar(context, message, AppColors.kWarningColor, duration);
  }

  static void _showSnackbar(
    BuildContext context,
    String message,
    Color backgroundColor,
    Duration duration,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
