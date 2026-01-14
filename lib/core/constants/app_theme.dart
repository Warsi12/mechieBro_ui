import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors

  static const Color primaryColor = Color(0xFFFF2C2C); // User specified Red
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF2C2C), Color(0xFFFF5252)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color scaffoldBackgroundColor = Color(0xFFF8F9FA); // Off-White
  static const Color cardColor = Colors.white; 
  static const Color textDark = Color(0xFF2D3436); // Dark Grey for text
  static const Color textDim = Color(0xFF636E72); // Dim Grey for subtitles

  static final ThemeData themeData = ThemeData(
    useMaterial3: true,
    fontFamily: GoogleFonts.poppins().fontFamily,
    
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      secondary: Colors.black,
      background: scaffoldBackgroundColor,
      surface: cardColor,
      brightness: Brightness.light, 
    ),
    
    scaffoldBackgroundColor: scaffoldBackgroundColor,

    appBarTheme: const AppBarTheme(
      backgroundColor: scaffoldBackgroundColor,
      foregroundColor: textDark,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: textDark, 
        fontSize: 20, 
        fontWeight: FontWeight.bold
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      bodyLarge: const TextStyle(color: textDark),
      bodyMedium: const TextStyle(color: textDark),
      titleLarge: const TextStyle(color: textDark, fontWeight: FontWeight.bold),
    ),
  );
}
