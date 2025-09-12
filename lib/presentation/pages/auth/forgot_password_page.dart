import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/auth_state.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../common/widgets/auth_button.dart';
import '../../common/widgets/auth_text_field.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _emailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleResetPassword() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        AuthPasswordResetRequested(email: _emailController.text.trim()),
      );
    }
  }

  @override
  Widget build(final BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Reset Password'),
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    body: BlocListener<AuthBloc, dynamic>(
      listener: (final context, final state) {
        if (state is AuthPasswordResetSent) {
          setState(() {
            _emailSent = true;
          });
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                _buildHeader(),
                const SizedBox(height: 48),
                if (!_emailSent) ...[
                  _buildForm(),
                  const SizedBox(height: 24),
                  _buildResetButton(),
                ] else ...[
                  _buildSuccessMessage(),
                  const SizedBox(height: 24),
                  _buildBackToLoginButton(),
                ],
                const SizedBox(height: 32),
                _buildBackToLoginLink(),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildHeader() => Column(
    children: [
      Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.accent.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          _emailSent ? Icons.mark_email_read : Icons.lock_reset,
          size: 40,
          color: _emailSent ? AppColors.success : AppColors.accent,
        ),
      ),
      const SizedBox(height: 24),
      Text(
        _emailSent ? 'Check Your Email' : 'Forgot Password?',
        style: AppTextStyles.authTitle.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        _emailSent
            ? "We've sent a password reset link to your email address"
            : "Don't worry! Enter your email and we'll send you a reset link",
        style: AppTextStyles.authSubtitle.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );

  Widget _buildForm() => Column(
    children: [
      AuthTextField(
        label: 'Email Address',
        hint: 'Enter your email address',
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.done,
        autofillHints: const [AutofillHints.email],
        onSubmitted: (_) => _handleResetPassword(),
        validator: (final value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your email';
          }
          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
            return 'Please enter a valid email';
          }
          return null;
        },
      ),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.infoLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.info),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: AppColors.info, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                "We'll send you a secure link to reset your password. The link will expire in 1 hour.",
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.info),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _buildResetButton() => BlocBuilder<AuthBloc, dynamic>(
    builder: (final context, final state) => AuthButton(
      text: 'Send Reset Link',
      onPressed: state is AuthLoading ? null : _handleResetPassword,
      isLoading: state is AuthLoading,
    ),
  );

  Widget _buildSuccessMessage() => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: AppColors.successLight,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.success),
    ),
    child: Column(
      children: [
        const Icon(
          Icons.check_circle_outline,
          size: 48,
          color: AppColors.success,
        ),
        const SizedBox(height: 16),
        Text(
          'Email Sent Successfully!',
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.success,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "We've sent a password reset link to ${_emailController.text}. Please check your inbox and follow the instructions to reset your password.",
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.success),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.tips_and_updates_outlined,
                color: AppColors.warning,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Check your spam folder if you don't see the email",
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.warning,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildBackToLoginButton() => AuthButton(
    text: 'Back to Sign In',
    onPressed: () => context.go('/login'),
  );

  Widget _buildBackToLoginLink() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        'Remember your password? ',
        style: AppTextStyles.bodyMedium.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      TextButton(
        onPressed: () => context.go('/login'),
        child: Text(
          'Sign In',
          style: AppTextStyles.linkText.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}
