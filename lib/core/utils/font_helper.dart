import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/font_constants.dart';

/// Helper class for font management and text styles
class FontHelper {
  // Private constructor to prevent instantiation
  FontHelper._();

  /// Get primary font family
  static String get primaryFont => FontConstants.primaryFont;

  /// Get secondary font family
  static String get secondaryFont => FontConstants.secondaryFont;

  /// Get display font family
  static String get displayFont => FontConstants.displayFont;

  /// Get mono font family
  static String get monoFont => FontConstants.monoFont;

  /// Create text style with primary font
  static TextStyle primary({
    final double? fontSize,
    final FontWeight? fontWeight,
    final Color? color,
    final double? letterSpacing,
    final double? height,
  }) => GoogleFonts.inter(
    fontSize: fontSize ?? FontConstants.bodyMedium,
    fontWeight: fontWeight ?? FontConstants.regular,
    color: color,
    letterSpacing: letterSpacing ?? FontConstants.letterSpacingNormal,
    height: height ?? FontConstants.lineHeightNormal,
  );

  /// Create text style with secondary font
  static TextStyle secondary({
    final double? fontSize,
    final FontWeight? fontWeight,
    final Color? color,
    final double? letterSpacing,
    final double? height,
  }) => GoogleFonts.roboto(
    fontSize: fontSize ?? FontConstants.bodyMedium,
    fontWeight: fontWeight ?? FontConstants.regular,
    color: color,
    letterSpacing: letterSpacing ?? FontConstants.letterSpacingNormal,
    height: height ?? FontConstants.lineHeightNormal,
  );

  /// Create text style with display font
  static TextStyle display({
    final double? fontSize,
    final FontWeight? fontWeight,
    final Color? color,
    final double? letterSpacing,
    final double? height,
  }) => GoogleFonts.poppins(
    fontSize: fontSize ?? FontConstants.headlineMedium,
    fontWeight: fontWeight ?? FontConstants.semiBold,
    color: color,
    letterSpacing: letterSpacing ?? FontConstants.letterSpacingTight,
    height: height ?? FontConstants.lineHeightTight,
  );

  /// Create text style with mono font
  static TextStyle mono({
    final double? fontSize,
    final FontWeight? fontWeight,
    final Color? color,
    final double? letterSpacing,
    final double? height,
  }) => GoogleFonts.jetBrainsMono(
    fontSize: fontSize ?? FontConstants.bodyMedium,
    fontWeight: fontWeight ?? FontConstants.regular,
    color: color,
    letterSpacing: letterSpacing ?? FontConstants.letterSpacingNormal,
    height: height ?? FontConstants.lineHeightNormal,
  );

  /// Predefined text styles for common use cases
  static TextStyle get heading1 => display(
    fontSize: FontConstants.displayLarge,
    fontWeight: FontConstants.bold,
  );

  static TextStyle get heading2 => display(
    fontSize: FontConstants.displayMedium,
    fontWeight: FontConstants.bold,
  );

  static TextStyle get heading3 => display(
    fontSize: FontConstants.displaySmall,
    fontWeight: FontConstants.semiBold,
  );

  static TextStyle get title => primary(
    fontSize: FontConstants.titleLarge,
    fontWeight: FontConstants.semiBold,
  );

  static TextStyle get subtitle => primary(
    fontSize: FontConstants.titleMedium,
    fontWeight: FontConstants.medium,
  );

  static TextStyle get body => primary(
    fontSize: FontConstants.bodyMedium,
    fontWeight: FontConstants.regular,
  );

  static TextStyle get caption => primary(
    fontSize: FontConstants.bodySmall,
    fontWeight: FontConstants.regular,
  );

  static TextStyle get button => primary(
    fontSize: FontConstants.labelLarge,
    fontWeight: FontConstants.medium,
  );

  static TextStyle get overline => primary(
    fontSize: FontConstants.labelSmall,
    fontWeight: FontConstants.medium,
    letterSpacing: FontConstants.letterSpacingWide,
  );
}
