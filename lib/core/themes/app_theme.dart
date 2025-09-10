import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/font_constants.dart';
import '../utils/font_helper.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    // Global font family
    fontFamily: FontConstants.primaryFont,
    textTheme: _buildTextTheme(Brightness.light),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      titleTextStyle: FontHelper.title.copyWith(
        color: Colors.deepPurple,
        fontWeight: FontConstants.semiBold,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 4,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: FontHelper.button,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(textStyle: FontHelper.button),
    ),
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: FontHelper.body,
      hintStyle: FontHelper.body.copyWith(color: Colors.grey),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.dark,
    ),
    // Global font family
    fontFamily: FontConstants.primaryFont,
    textTheme: _buildTextTheme(Brightness.dark),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      titleTextStyle: FontHelper.title.copyWith(
        color: Colors.white,
        fontWeight: FontConstants.semiBold,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 4,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: FontHelper.button,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(textStyle: FontHelper.button),
    ),
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: FontHelper.body,
      hintStyle: FontHelper.body.copyWith(color: Colors.grey),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  /// Build text theme with consistent typography
  static TextTheme _buildTextTheme(final Brightness brightness) {
    final color = brightness == Brightness.light ? Colors.black : Colors.white;

    return TextTheme(
      // Display styles
      displayLarge: FontHelper.heading1.copyWith(color: color),
      displayMedium: FontHelper.heading2.copyWith(color: color),
      displaySmall: FontHelper.heading3.copyWith(color: color),

      // Headline styles
      headlineLarge: GoogleFonts.poppins(
        fontSize: FontConstants.headlineLarge,
        fontWeight: FontConstants.semiBold,
        color: color,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: FontConstants.headlineMedium,
        fontWeight: FontConstants.semiBold,
        color: color,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: FontConstants.headlineSmall,
        fontWeight: FontConstants.semiBold,
        color: color,
      ),

      // Title styles
      titleLarge: FontHelper.title.copyWith(color: color),
      titleMedium: FontHelper.subtitle.copyWith(color: color),
      titleSmall: GoogleFonts.inter(
        fontSize: FontConstants.titleSmall,
        fontWeight: FontConstants.medium,
        color: color,
      ),

      // Body styles
      bodyLarge: GoogleFonts.inter(
        fontSize: FontConstants.bodyLarge,
        fontWeight: FontConstants.regular,
        color: color,
      ),
      bodyMedium: FontHelper.body.copyWith(color: color),
      bodySmall: FontHelper.caption.copyWith(color: color),

      // Label styles
      labelLarge: FontHelper.button.copyWith(color: color),
      labelMedium: GoogleFonts.inter(
        fontSize: FontConstants.labelMedium,
        fontWeight: FontConstants.medium,
        color: color,
      ),
      labelSmall: FontHelper.overline.copyWith(color: color),
    );
  }
}
