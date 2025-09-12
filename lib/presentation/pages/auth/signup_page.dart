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

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignup() {
    if (_formKey.currentState?.validate() ?? false) {
      if (!_agreeToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please agree to the Terms and Conditions'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      context.read<AuthBloc>().add(
        AuthSignupRequested(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          name: _nameController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(final BuildContext context) => Scaffold(
    body: BlocListener<AuthBloc, dynamic>(
      listener: (final context, final state) {
        if (state is AuthEmailVerificationPending) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Verification email sent to ${state.email}. Please check your inbox.',
              ),
              backgroundColor: AppColors.success,
            ),
          );
          context.go('/login');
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
        child: Column(
          children: [
            // Header section
            Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
              child: _buildHeader(),
            ),
            // Scrollable form section
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildForm(),
                      const SizedBox(height: 8),
                      _buildTermsCheckbox(),
                      const SizedBox(height: 12),
                      _buildSignupButton(),
                      const SizedBox(height: 12),
                      _buildLoginLink(),
                      const SizedBox(height: 16), // Extra padding at bottom
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _buildHeader() => Text(
    'Sign Up',
    style: AppTextStyles.authTitle.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    ),
  );

  Widget _buildForm() => Column(
    children: [
      AuthTextField(
        label: 'Name *',
        hint: 'Enter your full name',
        controller: _nameController,
        autofillHints: const [AutofillHints.name],
        validator: (final value) {
          if (value == null || value.isEmpty) {
            return 'Name is required';
          }
          if (value.trim().length < 2) {
            return 'Name must be at least 2 characters';
          }
          if (value.trim().length > 50) {
            return 'Name cannot exceed 50 characters';
          }
          return null;
        },
      ),
      const SizedBox(height: 12),
      AuthTextField(
        label: 'Email Address *',
        hint: 'Enter your email',
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        validator: (final value) {
          if (value == null || value.isEmpty) {
            return 'Email address is required';
          }
          final trimmedValue = value.trim();
          if (trimmedValue.isEmpty) {
            return 'Email address is required';
          }
          if (!RegExp(
            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
          ).hasMatch(trimmedValue)) {
            return 'Please enter a valid email address';
          }
          return null;
        },
      ),
      const SizedBox(height: 12),
      AuthTextField(
        label: 'Phone Number *',
        hint: 'Enter your phone number',
        controller: _phoneController,
        keyboardType: TextInputType.phone,
        autofillHints: const [AutofillHints.telephoneNumber],
        validator: (final value) {
          if (value == null || value.isEmpty) {
            return 'Phone number is required';
          }
          final cleanedValue = value.replaceAll(RegExp(r'[\s\-\(\)]'), '');
          if (cleanedValue.isEmpty) {
            return 'Phone number is required';
          }
          if (!RegExp(r'^\d{10}$').hasMatch(cleanedValue)) {
            return 'Phone number must be exactly 10 digits';
          }
          return null;
        },
      ),
      const SizedBox(height: 12),
      AuthTextField(
        label: 'Password *',
        hint: 'Create a password',
        controller: _passwordController,
        obscureText: _obscurePassword,
        textInputAction: TextInputAction.done,
        autofillHints: const [AutofillHints.newPassword],
        onSubmitted: (_) => _handleSignup(),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        ),
        validator: (final value) {
          if (value == null || value.isEmpty) {
            return 'Password is required';
          }
          if (value.length < 8) {
            return 'Password must be at least 8 characters';
          }
          if (value.length > 128) {
            return 'Password cannot exceed 128 characters';
          }
          return null;
        },
      ),
    ],
  );

  Widget _buildTermsCheckbox() => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Checkbox(
        value: _agreeToTerms,
        onChanged: (final value) {
          setState(() {
            _agreeToTerms = value ?? false;
          });
        },
        activeColor: Theme.of(context).colorScheme.primary,
      ),
      const SizedBox(width: 8),
      Expanded(
        child: RichText(
          text: TextSpan(
            style: AppTextStyles.bodyMedium.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            children: [
              const TextSpan(text: 'I agree to the '),
              TextSpan(
                text: 'Terms and Conditions',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const TextSpan(text: ' and '),
              TextSpan(
                text: 'Privacy Policy',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );

  Widget _buildSignupButton() => BlocBuilder<AuthBloc, dynamic>(
    builder: (final context, final state) => AuthButton(
      text: 'Create Account',
      onPressed: state is AuthLoading ? null : _handleSignup,
      isLoading: state is AuthLoading,
    ),
  );

  Widget _buildLoginLink() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        'Already have an account? ',
        style: AppTextStyles.bodyMedium.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      TextButton(
        onPressed: () => context.go('/login'),
        child: Text(
          'Sign In',
          style: AppTextStyles.linkText.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}
