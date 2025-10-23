import 'package:flutter/material.dart';

class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  // (Tugas 1 & 4) Styling dengan Theme
  // Menggunakan 'final' karena ThemeData() tidak 'const'
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF263238),
    scaffoldBackgroundColor: const Color(0xFF121212), // Latar belakang gelap

    appBarTheme: AppBarTheme(
      color: const Color(0xFF212121), // Warna AppBar
      elevation: 0,
      centerTitle: true,
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
    ),

    textTheme: const TextTheme(
      titleLarge:
          TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
      titleMedium:
          TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
      bodyMedium: TextStyle(color: Colors.white70, fontSize: 14),
    ),

    // Menggunakan CardThemeData (bukan CardTheme)
    cardTheme: CardThemeData( 
      color: const Color(0xFF303030), // Warna kartu
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
    ),

    colorScheme: const ColorScheme.dark(
      primary: Colors.blueAccent,
      secondary: Colors.cyanAccent,
      background: Color(0xFF121212),
      surface: Color(0xFF303030),
    ),
  );
}

