import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFF4ECF8),
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF7D3AB5),
      onPrimary: Colors.white,
      secondary: Color(0xFFB67ECC),
      onSecondary: Colors.white,
      error: Color(0xFFB00020),
      onError: Colors.white,
      background: Color(0xFFF3E8F7),
      onBackground: Color(0xFF2E1D44),
      surface: Color(0xFFF6EEFA),
      onSurface: Color(0xFF3D2B52),
      tertiary: Color(0xFFD9B8EA),
      shadow: Color(0xFFD8C7E6),
      surfaceVariant: Color(0xFFEBE0F2),
      outline: Color(0xFFB79CC9),
      inverseSurface: Color(0xFF31264A),
      inversePrimary: Color(0xFFB58AE1),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFFF7F1F8),
      elevation: 0,
      centerTitle: true,
      foregroundColor: const Color(0xFF3B2150),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF7D3AB5),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF6EEFA),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFF8F7CFF), width: 2),
      ),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFFF6EEFA),
      elevation: 8,
      shadowColor: const Color(0xFFD8C7E6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(
      TextTheme(
        headlineMedium: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Color(0xFF3B2150),
        ),
        titleLarge: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFF4A3662),
        ),
        bodyLarge: const TextStyle(fontSize: 16, color: Color(0xFF4E3C62)),
        bodyMedium: TextStyle(fontSize: 14, color: Colors.purple.shade800),
      ),
    ),
  );
}
