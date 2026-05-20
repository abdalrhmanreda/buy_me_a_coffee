import 'package:flutter/material.dart';
import '../../config/colors/app_colors.dart';

extension ContextExtension on BuildContext {
  // Theme helpers
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // Media Query helpers
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get devicePixelRatio => MediaQuery.of(this).devicePixelRatio;
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;
  EdgeInsets get viewPadding => MediaQuery.of(this).viewPadding;

  // Responsive Helpers
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;
  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  bool get isDesktop => screenWidth >= 1200;

  // Navigation helpers
  void pop<T>([T? result]) => Navigator.of(this).pop(result);
  void popUntil(String routeName) =>
      Navigator.of(this).popUntil((route) => route.settings.name == routeName);

  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) =>
      Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);

  Future<T?> pushReplacementNamed<T, TO>(
    String routeName, {
    Object? arguments,
  }) => Navigator.of(
    this,
  ).pushReplacementNamed<T, TO>(routeName, arguments: arguments);

  Future<T?> pushNamedAndRemoveUntil<T>(
    String routeName,
    String untilRouteName, {
    Object? arguments,
  }) => Navigator.of(this).pushNamedAndRemoveUntil<T>(
    routeName,
    (route) => route.settings.name == untilRouteName,
    arguments: arguments,
  );

  // Snackbar helpers
  void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(
      this,
    ).showSnackBar(SnackBar(content: Text(message), duration: duration));
  }

  void showErrorSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.kErrorColor,
        duration: duration,
      ),
    );
  }

  void showSuccessSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.kSuccessColor,
        duration: duration,
      ),
    );
  }

  // Dynamic color helpers
  Color getDynamicColor({required Color lightColor, required Color darkColor}) {
    return theme.brightness == Brightness.light ? lightColor : darkColor;
  }

  Color getPrimaryColor() => getDynamicColor(
    lightColor: AppColors.kPrimaryColor,
    darkColor: AppColors.kAccentColor,
  );

  Color getBackgroundColor() => getDynamicColor(
    lightColor: AppColors.kBackgroundLight,
    darkColor: AppColors.kBackgroundDark,
  );

  Color getSurfaceColor() => getDynamicColor(
    lightColor: AppColors.kSurfaceLight,
    darkColor: AppColors.kSurfaceDark,
  );

  Color getTextPrimaryColor() => getDynamicColor(
    lightColor: AppColors.kTextPrimaryLight,
    darkColor: AppColors.kTextPrimaryDark,
  );

  Color getTextSecondaryColor() => getDynamicColor(
    lightColor: AppColors.kTextSecondaryLight,
    darkColor: AppColors.kTextSecondaryDark,
  );
}
