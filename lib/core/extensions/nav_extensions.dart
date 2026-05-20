import 'package:flutter/material.dart';

extension NavExtension on BuildContext {
  /// Navigate to a named route
  Future<T?> navigateTo<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }

  /// Replace current route with new route
  Future<T?> navigateToReplacement<T, TO>(
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.of(
      this,
    ).pushReplacementNamed<T, TO>(routeName, arguments: arguments);
  }

  /// Navigate to route and remove all routes below it
  Future<T?> navigateToAndRemoveUntil<T>(
    String routeName,
    String untilRouteName, {
    Object? arguments,
  }) {
    return Navigator.of(this).pushNamedAndRemoveUntil<T>(
      routeName,
      (route) => route.settings.name == untilRouteName,
      arguments: arguments,
    );
  }

  /// Pop current route
  void goBack<T>([T? result]) {
    Navigator.of(this).pop<T>(result);
  }

  /// Pop until a specific route
  void popUntilRoute(String routeName) {
    Navigator.of(this).popUntil((route) => route.settings.name == routeName);
  }

  /// Pop all routes except home
  void popToHome() {
    Navigator.of(this).popUntil((route) => route.isFirst);
  }

  /// Check if can pop
  bool get canPop => Navigator.of(this).canPop();
}
