// lib/utils/theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  // ── Colours ────────────────────────────────────────────────────────────────
  static const Color white       = Color(0xFFFFFFFF);
  static const Color black       = Color(0xFF000000);
  static const Color igBlue      = Color(0xFF0095F6);
  static const Color igRed       = Color(0xFFE1306C);
  static const Color lightGray   = Color(0xFFF0F0F0);
  static const Color mediumGray  = Color(0xFF8E8E8E);
  static const Color divider     = Color(0xFFDBDBDB);

  // Instagram gradient (story ring / logo)
  static const LinearGradient storyGradient = LinearGradient(
    colors: [Color(0xFFF9CE34), Color(0xFFEE2A7B), Color(0xFF6228D7)],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );

  // ── Text styles ────────────────────────────────────────────────────────────
  static const TextStyle username = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    color: black,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: black,
  );

  static const TextStyle secondary = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: mediumGray,
  );

  static const TextStyle likeCount = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    color: black,
  );

  // ── ThemeData ──────────────────────────────────────────────────────────────
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: white,
        appBarTheme: const AppBarTheme(
          backgroundColor: white,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        dividerColor: divider,
        dividerTheme: const DividerThemeData(
          color: divider,
          thickness: 0.5,
          space: 0,
        ),
      );
}
