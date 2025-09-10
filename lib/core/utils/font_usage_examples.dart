import 'package:flutter/material.dart';

import '../constants/font_constants.dart';
import 'font_helper.dart';

/// Examples of how to use the font system
class FontUsageExamples {
  // Private constructor to prevent instantiation
  FontUsageExamples._();

  /// Example 1: Using predefined text styles
  static Widget predefinedStyles() => Column(
    children: [
      Text('Heading 1', style: FontHelper.heading1),
      Text('Heading 2', style: FontHelper.heading2),
      Text('Heading 3', style: FontHelper.heading3),
      Text('Title', style: FontHelper.title),
      Text('Subtitle', style: FontHelper.subtitle),
      Text('Body Text', style: FontHelper.body),
      Text('Caption', style: FontHelper.caption),
      Text('Button Text', style: FontHelper.button),
      Text('OVERLINE', style: FontHelper.overline),
    ],
  );

  /// Example 2: Using font families directly
  static Widget fontFamilies() => Column(
    children: [
      Text('Primary Font (Inter)', style: FontHelper.primary()),
      Text('Secondary Font (Roboto)', style: FontHelper.secondary()),
      Text('Display Font (Poppins)', style: FontHelper.display()),
      Text('Mono Font (JetBrains Mono)', style: FontHelper.mono()),
    ],
  );

  /// Example 3: Custom text styles with parameters
  static Widget customStyles() => Column(
    children: [
      Text(
        'Custom Primary',
        style: FontHelper.primary(
          fontSize: FontConstants.headlineMedium,
          fontWeight: FontConstants.bold,
          color: Colors.blue,
        ),
      ),
      Text(
        'Custom Display',
        style: FontHelper.display(
          fontSize: FontConstants.titleLarge,
          fontWeight: FontConstants.extraBold,
          letterSpacing: FontConstants.letterSpacingWide,
        ),
      ),
      Text(
        'Custom Mono',
        style: FontHelper.mono(
          fontSize: FontConstants.bodyLarge,
          fontWeight: FontConstants.medium,
          color: Colors.green,
        ),
      ),
    ],
  );

  /// Example 4: Using theme text styles
  static Widget themeStyles(final BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text('Display Large', style: theme.textTheme.displayLarge),
        Text('Headline Medium', style: theme.textTheme.headlineMedium),
        Text('Title Large', style: theme.textTheme.titleLarge),
        Text('Body Medium', style: theme.textTheme.bodyMedium),
        Text('Label Large', style: theme.textTheme.labelLarge),
      ],
    );
  }

  /// Example 5: Responsive text styles
  static Widget responsiveStyles(final BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Text(
          'Responsive Heading',
          style: FontHelper.heading1.copyWith(
            fontSize: screenWidth > 600
                ? FontConstants.displayLarge
                : FontConstants.headlineLarge,
          ),
        ),
        Text(
          'Responsive Body',
          style: FontHelper.body.copyWith(
            fontSize: screenWidth > 600
                ? FontConstants.bodyLarge
                : FontConstants.bodyMedium,
          ),
        ),
      ],
    );
  }

  /// Example 6: Text with different weights
  static Widget fontWeightExamples() => Column(
    children: [
      Text('Light', style: FontHelper.primary(fontWeight: FontConstants.light)),
      Text(
        'Regular',
        style: FontHelper.primary(fontWeight: FontConstants.regular),
      ),
      Text(
        'Medium',
        style: FontHelper.primary(fontWeight: FontConstants.medium),
      ),
      Text(
        'Semi Bold',
        style: FontHelper.primary(fontWeight: FontConstants.semiBold),
      ),
      Text('Bold', style: FontHelper.primary(fontWeight: FontConstants.bold)),
      Text(
        'Extra Bold',
        style: FontHelper.primary(fontWeight: FontConstants.extraBold),
      ),
    ],
  );

  /// Example 7: Text with different line heights
  static Widget lineHeightExamples() => Column(
    children: [
      Text(
        'Tight Line Height\nSecond Line',
        style: FontHelper.body.copyWith(height: FontConstants.lineHeightTight),
      ),
      Text(
        'Normal Line Height\nSecond Line',
        style: FontHelper.body.copyWith(height: FontConstants.lineHeightNormal),
      ),
      Text(
        'Relaxed Line Height\nSecond Line',
        style: FontHelper.body.copyWith(
          height: FontConstants.lineHeightRelaxed,
        ),
      ),
      Text(
        'Loose Line Height\nSecond Line',
        style: FontHelper.body.copyWith(height: FontConstants.lineHeightLoose),
      ),
    ],
  );
}
