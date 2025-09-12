import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

enum AuthButtonType { primary, secondary, outline, text }

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = AuthButtonType.primary,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
    this.size = AuthButtonSize.large,
  });

  final String text;
  final VoidCallback? onPressed;
  final AuthButtonType type;
  final bool isLoading;
  final bool isFullWidth;
  final Widget? icon;
  final AuthButtonSize size;

  @override
  Widget build(final BuildContext context) {
    final textStyle = _getTextStyle();

    var buttonChild = _buildButtonChild(textStyle);

    if (isFullWidth) {
      buttonChild = SizedBox(width: double.infinity, child: buttonChild);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: buttonChild,
    );
  }

  Widget _buildButtonChild(final TextStyle textStyle) {
    if (isLoading) {
      return _buildLoadingButton(textStyle);
    }

    if (icon != null) {
      return _buildButtonWithIcon(textStyle);
    }

    return _buildSimpleButton(textStyle);
  }

  Widget _buildLoadingButton(final TextStyle textStyle) => ElevatedButton(
    onPressed: null,
    style: _getButtonStyle(),
    child: SizedBox(
      height: _getHeight(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(_getLoadingColor()),
            ),
          ),
          const SizedBox(width: 12),
          Text('Loading...', style: textStyle),
        ],
      ),
    ),
  );

  Widget _buildButtonWithIcon(final TextStyle textStyle) => ElevatedButton.icon(
    onPressed: onPressed,
    style: _getButtonStyle(),
    icon: icon,
    label: Text(text, style: textStyle),
  );

  Widget _buildSimpleButton(final TextStyle textStyle) => ElevatedButton(
    onPressed: onPressed,
    style: _getButtonStyle(),
    child: SizedBox(
      height: _getHeight(),
      child: Center(child: Text(text, style: textStyle)),
    ),
  );

  ButtonStyle _getButtonStyle() {
    switch (type) {
      case AuthButtonType.primary:
        return ElevatedButton.styleFrom(
          backgroundColor: onPressed != null
              ? AppColors.buttonPrimary
              : AppColors.buttonDisabled,
          foregroundColor: AppColors.buttonText,
          elevation: onPressed != null ? 2 : 0,
          shadowColor: AppColors.shadow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: _getPadding(),
        );
      case AuthButtonType.secondary:
        return ElevatedButton.styleFrom(
          backgroundColor: onPressed != null
              ? AppColors.buttonSecondary
              : AppColors.buttonDisabled,
          foregroundColor: AppColors.buttonText,
          elevation: onPressed != null ? 2 : 0,
          shadowColor: AppColors.shadow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: _getPadding(),
        );
      case AuthButtonType.outline:
        return OutlinedButton.styleFrom(
          foregroundColor: onPressed != null
              ? AppColors.primary
              : AppColors.textDisabled,
          side: BorderSide(
            color: onPressed != null
                ? AppColors.primary
                : AppColors.textDisabled,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: _getPadding(),
        );
      case AuthButtonType.text:
        return TextButton.styleFrom(
          foregroundColor: onPressed != null
              ? AppColors.primary
              : AppColors.textDisabled,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: _getPadding(),
        );
    }
  }

  TextStyle _getTextStyle() {
    switch (type) {
      case AuthButtonType.primary:
      case AuthButtonType.secondary:
        return AppTextStyles.buttonText.copyWith(
          color: onPressed != null
              ? AppColors.buttonText
              : AppColors.textDisabled,
        );
      case AuthButtonType.outline:
      case AuthButtonType.text:
        return AppTextStyles.buttonText.copyWith(
          color: onPressed != null ? AppColors.primary : AppColors.textDisabled,
        );
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case AuthButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case AuthButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 12);
      case AuthButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
    }
  }

  double _getHeight() {
    switch (size) {
      case AuthButtonSize.small:
        return 32;
      case AuthButtonSize.medium:
        return 40;
      case AuthButtonSize.large:
        return 48;
    }
  }

  Color _getLoadingColor() {
    switch (type) {
      case AuthButtonType.primary:
      case AuthButtonType.secondary:
        return AppColors.buttonText;
      case AuthButtonType.outline:
      case AuthButtonType.text:
        return AppColors.primary;
    }
  }
}

enum AuthButtonSize { small, medium, large }
