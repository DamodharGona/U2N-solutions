import 'package:flutter/material.dart';

enum TextType {
  displayLarge,
  displayMedium,
  displaySmall,
  headlineLarge,
  headlineMedium,
  headlineSmall,
  titleLarge,
  titleMedium,
  titleSmall,
  bodyLarge,
  bodyMedium,
  bodySmall,
  labelLarge,
  labelMedium,
  labelSmall,
}

enum TextColor {
  primary,
  secondary,
  tertiary,
  disabled,
  error,
  success,
  warning,
  info,
  onSurface,
  onSurfaceVariant,
  onBackground,
  onPrimary,
  onSecondary,
  onError,
}

class ThemeText extends StatelessWidget {
  const ThemeText(
    this.text, {
    super.key,
    this.type = TextType.bodyMedium,
    this.color = TextColor.onSurface,
    this.fontWeight,
    this.fontStyle,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textDecoration,
    this.height,
    this.letterSpacing,
  });

  final String text;
  final TextType type;
  final TextColor color;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? textDecoration;
  final double? height;
  final double? letterSpacing;

  @override
  Widget build(final BuildContext context) {
    final textStyle = _getTextStyle(context);
    final textColor = _getTextColor(context);

    return Text(
      text,
      style: textStyle.copyWith(
        color: textColor,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
        decoration: textDecoration,
        height: height,
        letterSpacing: letterSpacing,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  TextStyle _getTextStyle(final BuildContext context) => switch (type) {
    TextType.displayLarge => Theme.of(context).textTheme.displayLarge!,
    TextType.displayMedium => Theme.of(context).textTheme.displayMedium!,
    TextType.displaySmall => Theme.of(context).textTheme.displaySmall!,
    TextType.headlineLarge => Theme.of(context).textTheme.headlineLarge!,
    TextType.headlineMedium => Theme.of(context).textTheme.headlineMedium!,
    TextType.headlineSmall => Theme.of(context).textTheme.headlineSmall!,
    TextType.titleLarge => Theme.of(context).textTheme.titleLarge!,
    TextType.titleMedium => Theme.of(context).textTheme.titleMedium!,
    TextType.titleSmall => Theme.of(context).textTheme.titleSmall!,
    TextType.bodyLarge => Theme.of(context).textTheme.bodyLarge!,
    TextType.bodyMedium => Theme.of(context).textTheme.bodyMedium!,
    TextType.bodySmall => Theme.of(context).textTheme.bodySmall!,
    TextType.labelLarge => Theme.of(context).textTheme.labelLarge!,
    TextType.labelMedium => Theme.of(context).textTheme.labelMedium!,
    TextType.labelSmall => Theme.of(context).textTheme.labelSmall!,
  };

  Color _getTextColor(final BuildContext context) => switch (color) {
    TextColor.primary => Theme.of(context).colorScheme.primary,
    TextColor.secondary => Theme.of(context).colorScheme.secondary,
    TextColor.tertiary => Theme.of(context).colorScheme.tertiary,
    TextColor.disabled => Theme.of(
      context,
    ).colorScheme.onSurface.withOpacity(0.38),
    TextColor.error => Theme.of(context).colorScheme.error,
    TextColor.success => const Color(0xFF10B981),
    TextColor.warning => const Color(0xFFF59E0B),
    TextColor.info => const Color(0xFF3B82F6),
    TextColor.onSurface => Theme.of(context).colorScheme.onSurface,
    TextColor.onSurfaceVariant => Theme.of(
      context,
    ).colorScheme.onSurfaceVariant,
    TextColor.onBackground => Theme.of(context).colorScheme.onSurface,
    TextColor.onPrimary => Theme.of(context).colorScheme.onPrimary,
    TextColor.onSecondary => Theme.of(context).colorScheme.onSecondary,
    TextColor.onError => Theme.of(context).colorScheme.onError,
  };
}
