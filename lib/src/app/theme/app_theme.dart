import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme._();

  static const cityBlue = Color(0xFF6CABDD);
  static const pageBackground = Color(0xFFFBFCFD);
  static const softSurface = Color(0xFFF2F4F7);
  static const cardShadow = <BoxShadow>[
    BoxShadow(color: Color(0x061C3142), blurRadius: 10, offset: Offset(0, 4)),
  ];

  static ThemeData light() {
    final baseTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: cityBlue),
      useMaterial3: true,
    );

    return baseTheme.copyWith(
      scaffoldBackgroundColor: pageBackground,
      textTheme: GoogleFonts.figtreeTextTheme(baseTheme.textTheme),
      primaryTextTheme: GoogleFonts.figtreeTextTheme(
        baseTheme.primaryTextTheme,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF223647),
        elevation: 2,
        shadowColor: const Color(0x1A000000),
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        iconTheme: const IconThemeData(color: Color(0xFF223647)),
        titleTextStyle: GoogleFonts.outfit(
          textStyle: const TextStyle(
            color: Color(0xFF172A3A),
            fontSize: 18,
            fontWeight: FontWeight.w600,
            height: 1,
            letterSpacing: 0,
          ),
        ),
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
