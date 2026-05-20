import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../colors/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.kBackgroundLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.kPrimaryColor,
        secondary: AppColors.kSecondaryColor,
        surface: AppColors.kSurfaceLight,
        error: AppColors.kErrorColor,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.kSurfaceLight,
        foregroundColor: AppColors.kTextPrimaryLight,
        centerTitle: true,
        titleTextStyle: GoogleFonts.exo2(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryLight,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.kSurfaceLight,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.kPrimaryColor,
          foregroundColor: AppColors.kWhiteColor,
          elevation: 4,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: GoogleFonts.exo2(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.kPrimaryColor,
          side: const BorderSide(color: AppColors.kPrimaryColor),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: GoogleFonts.exo2(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.kPrimaryColor,
          textStyle: GoogleFonts.exo2(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.kLightGreyColor,
        filled: true,
        hintStyle: GoogleFonts.exo2(
          color: AppColors.kTextSecondaryLight,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.exo2(
          color: AppColors.kTextPrimaryLight,
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.kBorderGreyColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.kBorderGreyColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: AppColors.kPrimaryColor,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.kErrorColor),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.kSurfaceLight,
        elevation: 8,
        selectedItemColor: AppColors.kPrimaryColor,
        unselectedItemColor: AppColors.kTextSecondaryLight,
        selectedLabelStyle: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.kSurfaceLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.kLightGreyColor,
        selectedColor: AppColors.kPrimaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        labelStyle: GoogleFonts.exo2(
          color: AppColors.kTextPrimaryLight,
          fontSize: 12,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.exo2(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.kTextPrimaryLight,
        ),
        displayMedium: GoogleFonts.exo2(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.kTextPrimaryLight,
        ),
        displaySmall: GoogleFonts.exo2(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.kTextPrimaryLight,
        ),
        headlineLarge: GoogleFonts.exo2(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryLight,
        ),
        headlineMedium: GoogleFonts.exo2(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryLight,
        ),
        headlineSmall: GoogleFonts.exo2(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryLight,
        ),
        titleLarge: GoogleFonts.exo2(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryLight,
        ),
        titleMedium: GoogleFonts.exo2(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.kTextPrimaryLight,
        ),
        titleSmall: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.kTextPrimaryLight,
        ),
        bodyLarge: GoogleFonts.exo2(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextPrimaryLight,
        ),
        bodyMedium: GoogleFonts.exo2(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextPrimaryLight,
        ),
        bodySmall: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextSecondaryLight,
        ),
        labelLarge: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryLight,
        ),
        labelMedium: GoogleFonts.exo2(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.kTextPrimaryLight,
        ),
        labelSmall: GoogleFonts.exo2(
          fontSize: 10,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextSecondaryLight,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.kPrimaryColor,
        contentTextStyle: GoogleFonts.exo2(
          color: AppColors.kWhiteColor,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.kBackgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.kAccentColor,
        secondary: AppColors.kSecondaryColor,
        surface: AppColors.kSurfaceDark,
        error: AppColors.kErrorColor,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.kElevatedDark,
        foregroundColor: AppColors.kTextPrimaryDark,
        centerTitle: true,
        titleTextStyle: GoogleFonts.exo2(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryDark,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.kSurfaceDark,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.kAccentColor,
          foregroundColor: AppColors.kPrimaryColor,
          elevation: 4,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: GoogleFonts.exo2(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.kAccentColor,
          side: const BorderSide(color: AppColors.kAccentColor),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: GoogleFonts.exo2(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.kAccentColor,
          textStyle: GoogleFonts.exo2(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.kElevatedDark,
        filled: true,
        hintStyle: GoogleFonts.exo2(
          color: AppColors.kTextSecondaryDark,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.exo2(
          color: AppColors.kTextPrimaryDark,
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.kDarkGreyColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.kDarkGreyColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.kAccentColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.kErrorColor),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.kElevatedDark,
        elevation: 8,
        selectedItemColor: AppColors.kAccentColor,
        unselectedItemColor: AppColors.kTextSecondaryDark,
        selectedLabelStyle: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.kSurfaceDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.kElevatedDark,
        selectedColor: AppColors.kAccentColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        labelStyle: GoogleFonts.exo2(
          color: AppColors.kTextPrimaryDark,
          fontSize: 12,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.exo2(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.kTextPrimaryDark,
        ),
        displayMedium: GoogleFonts.exo2(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.kTextPrimaryDark,
        ),
        displaySmall: GoogleFonts.exo2(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.kTextPrimaryDark,
        ),
        headlineLarge: GoogleFonts.exo2(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryDark,
        ),
        headlineMedium: GoogleFonts.exo2(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryDark,
        ),
        headlineSmall: GoogleFonts.exo2(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryDark,
        ),
        titleLarge: GoogleFonts.exo2(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryDark,
        ),
        titleMedium: GoogleFonts.exo2(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.kTextPrimaryDark,
        ),
        titleSmall: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.kTextPrimaryDark,
        ),
        bodyLarge: GoogleFonts.exo2(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextPrimaryDark,
        ),
        bodyMedium: GoogleFonts.exo2(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextPrimaryDark,
        ),
        bodySmall: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextSecondaryDark,
        ),
        labelLarge: GoogleFonts.exo2(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.kTextPrimaryDark,
        ),
        labelMedium: GoogleFonts.exo2(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.kTextPrimaryDark,
        ),
        labelSmall: GoogleFonts.exo2(
          fontSize: 10,
          fontWeight: FontWeight.w400,
          color: AppColors.kTextSecondaryDark,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.kElevatedDark,
        contentTextStyle: GoogleFonts.exo2(
          color: AppColors.kTextPrimaryDark,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
