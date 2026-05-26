import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppConstants.primaryNavy,
      scaffoldBackgroundColor: AppConstants.bgWarmLight,
      
      // Color scheme configuration matching light-mode screens
      colorScheme: const ColorScheme.light(
        primary: AppConstants.primaryNavy,
        secondary: AppConstants.secondaryGold,
        surface: Colors.white,
        error: Color(0xFFBA1A1A),
      ),
      
      // Corporate Card Styles
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 2,
        shadowColor: const Color(0x0F000E27), // Soft navy shadow
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(
            color: AppConstants.borderOutline,
            width: 1.0,
          ),
        ),
      ),
      
      // Elevated Button Theme matching 'Create Account' / 'Save & Next' CTAs
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryNavy,
          foregroundColor: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          textStyle: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      chipTheme: const ChipThemeData(
        labelStyle: TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),

      snackBarTheme: const SnackBarThemeData(
        contentTextStyle: TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 13,
        ),
      ),

      // Text fields matching the border-b line style from the registration screen
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
        labelStyle: TextStyle(fontFamily: 'Montserrat', color: AppConstants.textMuted, fontSize: 13, fontWeight: FontWeight.bold),
        hintStyle: TextStyle(fontFamily: 'Montserrat', color: AppConstants.borderOutline, fontSize: 14),
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: AppConstants.borderOutline, width: 2),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppConstants.borderOutline, width: 2),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppConstants.primaryNavy, width: 2.5),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFBA1A1A), width: 2),
        ),
      ),

      // Text styles with Montserrat for body and Georgia for display headings
      fontFamily: 'Montserrat',
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppConstants.primaryNavy,
          letterSpacing: -1.0,
        ),
        displayMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppConstants.primaryNavy,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppConstants.primaryNavy,
        ),
        titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppConstants.textOnSurface,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: AppConstants.textOnSurface,
          height: 1.45,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: AppConstants.textMuted,
          height: 1.4,
        ),
      ),
      
      // Elegant scrollbars
      scrollbarTheme: const ScrollbarThemeData(
        thumbVisibility: WidgetStatePropertyAll(true),
        thickness: WidgetStatePropertyAll(4),
        radius: Radius.circular(10),
        thumbColor: WidgetStatePropertyAll(AppConstants.primaryNavy),
      ),
    );
  }
}
