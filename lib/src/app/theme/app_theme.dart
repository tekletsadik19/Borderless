import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme._();

  static const cityBlue = Color(0xFF6CABDD);

  static ThemeData light() {
    final baseTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: cityBlue),
      useMaterial3: true,
    );

    return baseTheme.copyWith(
      textTheme: GoogleFonts.figtreeTextTheme(baseTheme.textTheme),
      primaryTextTheme: GoogleFonts.figtreeTextTheme(
        baseTheme.primaryTextTheme,
      ),
    );
  }

  static ThemeData auth(ThemeData theme) {
    return theme.copyWith(
      textTheme: GoogleFonts.outfitTextTheme(theme.textTheme),
      primaryTextTheme: GoogleFonts.outfitTextTheme(theme.primaryTextTheme),
    );
  }

  static TextStyle outfit(TextStyle? textStyle) {
    return GoogleFonts.outfit(textStyle: textStyle);
  }

  static TextStyle figtree(TextStyle? textStyle) {
    return GoogleFonts.figtree(textStyle: textStyle);
  }
}
