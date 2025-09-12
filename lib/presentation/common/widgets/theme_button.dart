import 'package:flutter/material.dart';

enum ButtonType { primary, secondary, outline, text }

enum ButtonSize { small, medium, large }

class ThemeButton extends StatelessWidget {
  const ThemeButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final ButtonSize size;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;

  @override
  Widget build(final BuildContext context) {
    final buttonStyle = _getButtonStyle(context);

    Widget button;

    switch (type) {
      case ButtonType.primary:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: buttonStyle,
          child: _buildButtonContent(context),
        );
        break;
      case ButtonType.secondary:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: buttonStyle.copyWith(
            backgroundColor: WidgetStateProperty.all(
              Theme.of(context).colorScheme.secondary,
            ),
            foregroundColor: WidgetStateProperty.all(
              Theme.of(context).colorScheme.onSecondary,
            ),
          ),
          child: _buildButtonContent(context),
        );
        break;
      case ButtonType.outline:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: buttonStyle,
          child: _buildButtonContent(context),
        );
        break;
      case ButtonType.text:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          style: buttonStyle,
          child: _buildButtonContent(context),
        );
        break;
    }

    if (isFullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }

    return button;
  }

  ButtonStyle _getButtonStyle(final BuildContext context) {
    final baseStyle = switch (type) {
      ButtonType.primary => ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      ButtonType.secondary => ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        foregroundColor: Theme.of(context).colorScheme.onSecondary,
      ),
      ButtonType.outline => OutlinedButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.primary,
        side: BorderSide(color: Theme.of(context).colorScheme.primary),
      ),
      ButtonType.text => TextButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.primary,
      ),
    };

    return baseStyle.copyWith(
      textStyle: WidgetStateProperty.all(_getTextStyle(context)),
      padding: WidgetStateProperty.all(_getPadding()),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_getBorderRadius()),
        ),
      ),
    );
  }

  TextStyle _getTextStyle(final BuildContext context) => switch (size) {
    ButtonSize.small => Theme.of(context).textTheme.labelMedium!,
    ButtonSize.medium => Theme.of(context).textTheme.labelLarge!,
    ButtonSize.large => Theme.of(context).textTheme.titleMedium!,
  };

  EdgeInsets _getPadding() => switch (size) {
    ButtonSize.small => const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ButtonSize.medium => const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 12,
    ),
    ButtonSize.large => const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 16,
    ),
  };

  double _getBorderRadius() => switch (size) {
    ButtonSize.small => 8.0,
    ButtonSize.medium => 12.0,
    ButtonSize.large => 16.0,
  };

  Widget _buildButtonContent(final BuildContext context) {
    if (isLoading) {
      return SizedBox(
        height: _getIconSize(),
        width: _getIconSize(),
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: _getIconSize()),
          const SizedBox(width: 8),
          Text(text),
        ],
      );
    }

    return Text(text);
  }

  double _getIconSize() => switch (size) {
    ButtonSize.small => 16.0,
    ButtonSize.medium => 20.0,
    ButtonSize.large => 24.0,
  };
}
