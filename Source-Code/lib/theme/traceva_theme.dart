import 'package:flutter/material.dart';

/// Shared Traceva brand palette and Material 3 theme definitions.
class TracevaColors {
  TracevaColors._();

  // Brand purples
  static const Color deepPurple = Color(0xFF4C1D95);
  static const Color primaryPurple = Color(0xFF6D28D9);
  static const Color vividPurple = Color(0xFF7C3AED);
  static const Color accentViolet = Color(0xFF8B5CF6);
  static const Color softLavender = Color(0xFFC4B5FD);
  static const Color mistLavender = Color(0xFFEDE9FE);

  // Light surfaces
  static const Color lightBgTop = Color(0xFFFAF8FF);
  static const Color lightBgMid = Color(0xFFF1ECFE);
  static const Color lightBgBottom = Color(0xFFE6DCFE);
  static const Color lightInk = Color(0xFF1E1338);
  static const Color lightMutedInk = Color(0xFF64558A);

  // Dark surfaces
  static const Color darkBgTop = Color(0xFF0E0A1A);
  static const Color darkBgMid = Color(0xFF17102B);
  static const Color darkBgBottom = Color(0xFF221640);
  static const Color darkInk = Color(0xFFF5F3FF);
  static const Color darkMutedInk = Color(0xFFB4A6D6);
}

class TracevaTheme {
  TracevaTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: TracevaColors.primaryPurple,
      brightness: Brightness.light,
      primary: TracevaColors.primaryPurple,
      secondary: TracevaColors.accentViolet,
      surface: TracevaColors.lightBgTop,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: TracevaColors.lightBgTop,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: TracevaColors.lightInk,
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: TracevaColors.accentViolet,
      brightness: Brightness.dark,
      primary: TracevaColors.accentViolet,
      secondary: TracevaColors.softLavender,
      surface: TracevaColors.darkBgTop,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: TracevaColors.darkBgTop,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: TracevaColors.darkInk,
      ),
    );
  }
}
