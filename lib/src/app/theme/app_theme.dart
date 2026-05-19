import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static const fontFamily = 'Figtree';
  static const buttonFontFamily = 'Outfit';
  static const cityBlue = Color(0xFF6CABDD);

  static ThemeData light() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: cityBlue),
      fontFamily: fontFamily,
      useMaterial3: true,
    );
  }
}
