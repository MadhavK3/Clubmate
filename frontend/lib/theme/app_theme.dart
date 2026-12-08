import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Color Palette
  static const Color primaryPurple = Color(0xFF6A1B9A);
  static const Color primaryBlue = Color(0xFF1565C0);
  static const Color primaryPink = Color(0xFFAD1457);
  static const Color secondaryPurple = Color(0xFFCE93D8);
  static const Color secondaryBlue = Color(0xFF81D4FA);
  static const Color secondaryPink = Color(0xFFF48FB1);

  // Neutral Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkCard = Color(0xFF2C2C2C);
  static const Color lightCard = Color(0xFFFFFFFF);

  // Text Colors
  static const Color darkText = Color(0xFFE0E0E0);
  static const Color lightText = Color(0xFF333333);
  static const Color darkTextSecondary = Color(0xFFBDBDBD);
  static const Color lightTextSecondary = Color(0xFF757575);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryPurple, primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [secondaryPurple, secondaryBlue, secondaryPink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Glass Effect Colors
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);

  // Success, Warning, Error Colors
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color error = Color(0xFFC62828);
  static const Color info = Color(0xFF0277BD);

  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: primaryPurple,
      secondary: primaryBlue,
      tertiary: primaryPink,
      surface: lightSurface,
      error: error,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: lightText),
      displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: lightText),
      displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: lightText),
      headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: lightText),
      headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: lightText),
      headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: lightText),
      titleLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: lightText),
      titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: lightText),
      titleSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: lightText),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: lightText),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: lightText),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: lightTextSecondary),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: lightText),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: lightText),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: lightTextSecondary),
    )),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: lightText),
      iconTheme: const IconThemeData(color: lightText),
    ),
    cardTheme: CardThemeData(
      color: lightCard,
      elevation: 8,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryPurple,
        foregroundColor: Colors.white,
        elevation: 8,
        shadowColor: primaryPurple.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: lightSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryPurple, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: const TextStyle(color: lightTextSecondary),
      labelStyle: const TextStyle(color: lightText),
      prefixStyle: const TextStyle(color: lightText),
      suffixStyle: const TextStyle(color: lightText),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: lightSurface,
      selectedItemColor: primaryPurple,
      unselectedItemColor: lightTextSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryPurple,
      foregroundColor: Colors.white,
      elevation: 8,
    ),
    scaffoldBackgroundColor: lightBackground,
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: primaryPurple,
      secondary: primaryBlue,
      tertiary: primaryPink,
      surface: darkSurface,
      error: error,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: darkText),
      displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: darkText),
      displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: darkText),
      headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: darkText),
      headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: darkText),
      headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: darkText),
      titleLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: darkText),
      titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: darkText),
      titleSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: darkText),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: darkText),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: darkText),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: darkTextSecondary),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: darkText),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: darkText),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: darkTextSecondary),
    )),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: darkText),
      iconTheme: const IconThemeData(color: darkText),
    ),
    cardTheme: CardThemeData(
      color: darkCard,
      elevation: 8,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryPurple,
        foregroundColor: Colors.white,
        elevation: 8,
        shadowColor: primaryPurple.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryPurple, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: const TextStyle(color: darkTextSecondary),
      labelStyle: const TextStyle(color: darkText),
      prefixStyle: const TextStyle(color: darkText),
      suffixStyle: const TextStyle(color: darkText),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkSurface,
      selectedItemColor: primaryPurple,
      unselectedItemColor: darkTextSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryPurple,
      foregroundColor: Colors.white,
      elevation: 8,
    ),
    scaffoldBackgroundColor: darkBackground,
  );
}
