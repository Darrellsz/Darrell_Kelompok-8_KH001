import 'package:flutter/material.dart';

class NimConfig {
  static const String nim = '20250801150';
  static const bool isEven = true; // Akhiran 0 -> NIM Genap

  // Aturan Genap: Tema Biru/Indigo & Bahasa Default Indonesia
  static const Locale defaultLocale = Locale('id');
  static const Color primaryColor = Colors.indigo;
  static const int gridCrossAxisCount = 2;

  // Format AppBar: '[Judul] - [NIM]'
  static String formatAppBarTitle(String title) => '$title -$nim';

  // Aturan Genap: Cantumkan NIM pada judul data POST
  static String formatPostTitle(String title) => '$title -$nim';

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: primaryColor,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: primaryColor,
    brightness: Brightness.dark,
  );
}