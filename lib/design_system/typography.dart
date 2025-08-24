
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextTheme buildTextTheme(Brightness b) {
  final base = ThemeData(brightness: b).textTheme;
  return GoogleFonts.interTextTheme(base).copyWith(
    headlineLarge: GoogleFonts.outfit(fontSize: 36, fontWeight: FontWeight.w700),
    headlineMedium: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.w700),
    titleLarge: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700),
    bodyLarge: GoogleFonts.inter(fontSize: 16),
    labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
  );
}
