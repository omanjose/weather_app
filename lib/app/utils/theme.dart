// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class AppTheme {
//   static final lightTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.light,
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.green,
//       brightness: Brightness.light,
//     ),
//     textTheme: GoogleFonts.poppinsTextTheme(),
//     appBarTheme: const AppBarTheme(elevation: 1),
//   );
//
//   static final darkTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.dark,
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.teal,
//
//       brightness: Brightness.dark,
//     ),
//     textTheme: GoogleFonts.poppinsTextTheme(),
//     appBarTheme: const AppBarTheme(elevation: 1),
//   );
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  /// LIGHT THEME
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.light,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(),
    appBarTheme: const AppBarTheme(
      elevation: 1,
      foregroundColor: Colors.black,
      backgroundColor: Colors.white,
    ),
    iconTheme: const IconThemeData(
      color: Colors.black87,
    ),
  );

  /// DARK THEME
  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.dark,
    ),

    // All text pure white, highly visible
    textTheme: GoogleFonts.poppinsTextTheme(
      const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        bodySmall: TextStyle(color: Colors.white70),
        headlineMedium: TextStyle(color: Colors.white),
        titleMedium: TextStyle(color: Colors.white),
      ),
    ),

    // AppBar with white text/icons on dark background
    appBarTheme: const AppBarTheme(
      elevation: 1,
      foregroundColor: Colors.white,
      backgroundColor: Color(0xFF0D1F24),
    ),

    // Icons become light/white in dark mode
    iconTheme: const IconThemeData(
      color: Colors.white,
    ),

    // Card + surfaces slightly darker but not pitch black
    cardColor: const Color(0xFF1A2A30),
    scaffoldBackgroundColor: const Color(0xFF0C181D),
    dialogBackgroundColor: const Color(0xFF122227),
  );
}
