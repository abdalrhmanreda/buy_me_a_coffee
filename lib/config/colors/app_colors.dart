import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color kPrimaryColor = Color(0xFF1A1A1A);
  static const Color kPrimaryDark = Color(0xFF0D0D0D);
  static const Color kPrimaryLight = Color(0xFF2E2E2E);

  // Accent Colors
  static const Color kAccentColor = Color(0xFFD4AF37);
  static const Color kAccentLight = Color(0xFFE8C547);
  static const Color kAccentDark = Color(0xFFC19B1B);

  // Secondary Colors
  static const Color kSecondaryColor = Color(0xFFFF6B35);
  static const Color kSecondaryLight = Color(0xFFFF8555);
  static const Color kSecondaryDark = Color(0xFFE55A2B);

  // Neutral Colors
  static const Color kBlackColor = Color(0xFF000000);
  static const Color kWhiteColor = Color(0xFFFFFFFF);
  static const Color kGreyColor = Color(0xFF808080);
  static const Color kLightGreyColor = Color(0xFFF0F0F0);
  static const Color kDarkGreyColor = Color(0xFF4A4A4A);
  static const Color kBorderGreyColor = Color(0xFFE5E5E5);

  // Status Colors
  static const Color kSuccessColor = Color(0xFF4CAF50);
  static const Color kSuccessLight = Color(0xFF81C784);
  static const Color kErrorColor = Color(0xFFEF5350);
  static const Color kErrorLight = Color(0xFFE57373);
  static const Color kWarningColor = Color(0xFFFFC107);
  static const Color kWarningLight = Color(0xFFFFD54F);
  static const Color kInfoColor = Color(0xFF29B6F6);
  static const Color kInfoLight = Color(0xFF64B5F6);

  // Semantic Colors
  static const Color kDangerColor = Color(0xFFD32F2F);
  static const Color kSafetyColor = Color(0xFF388E3C);
  static const Color kCautionColor = Color(0xFFF57C00);

  // Background Colors
  static const Color kBackgroundLight = Color(0xFFFAFAFA);
  static const Color kBackgroundDark = Color(0xFF121212);
  static const Color kSurfaceLight = Color(0xFFFFFFFF);
  static const Color kSurfaceDark = Color(0xFF1E1E1E);
  static const Color kElevatedDark = Color(0xFF2A2A2A);

  // Text Colors
  static const Color kTextPrimaryLight = Color(0xFF212121);
  static const Color kTextPrimaryDark = Color(0xFFF5F5F5);
  static const Color kTextSecondaryLight = Color(0xFF757575);
  static const Color kTextSecondaryDark = Color(0xFFBDBDBD);

  // Transparency Colors
  static const Color kTransparent = Color(0x00000000);
  static const Color kShadowColor = Color(0x1F000000);

  // Gradient Colors
  static List<Color> getGradientColors() => const [
    kAccentColor,
    kSecondaryColor,
  ];

  static List<Color> getPrimaryGradientColors() => const [
    kPrimaryColor,
    kPrimaryDark,
  ];
}
