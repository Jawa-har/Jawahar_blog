import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF0F172A),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF0F172A),
      secondary: Color(0xFF06B6D4),
      background: Color(0xFFF8FAFC),
      surface: Colors.white,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(),
    scaffoldBackgroundColor: const Color(0xFFF8FAFC),
    useMaterial3: true,
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF0EA5A3),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF0EA5A3),
      secondary: Color(0xFF60A5FA),
      background: Color(0xFF0B1220),
      surface: Color(0xFF071127),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(
      ThemeData(brightness: Brightness.dark).textTheme,
    ),
    scaffoldBackgroundColor: const Color(0xFF071127),
    useMaterial3: true,
  );
}
