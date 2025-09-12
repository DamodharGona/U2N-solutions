import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/auth_state.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../common/widgets/auth_button.dart';
import '../../common/widgets/auth_divider.dart';
import '../../common/widgets/auth_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;
  bool _isPhoneLogin = false;
  bool _otpSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_isPhoneLogin) {
        // Send OTP
        _sendOTP();
      } else {
        context.read<AuthBloc>().add(
          AuthLoginRequested(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
        );
      }
    }
  }

  void _sendOTP() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        AuthOTPSendRequested(phoneNumber: _phoneController.text.trim()),
      );
    }
  }

  void _verifyOTP() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        AuthOTPVerifyRequested(
          phoneNumber: _phoneController.text.trim(),
          otpCode: _otpController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(final BuildContext context) => Scaffold(
    body: BlocListener<AuthBloc, dynamic>(
      listener: (final context, final state) {
        if (state is AuthAuthenticated) {
          context.go('/dashboard');
        } else if (state is AuthOTPSent) {
          setState(() {
            _otpSent = true;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('OTP sent to ${state.phoneNumber}'),
              backgroundColor: AppColors.success,
            ),
          );
        } else if (state is AuthOTPVerificationFailed) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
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
            // Scrollable middle section
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildLoginToggle(),
                      const SizedBox(height: 16),
                      _buildForm(),
                      const SizedBox(height: 12),
                      if (!(_isPhoneLogin && _otpSent)) _buildLoginButton(),
                      if (_isPhoneLogin && _otpSent) ...[
                        const SizedBox(height: 8),
                        _buildResendOTP(),
                      ],
                      const SizedBox(height: 6),
                      if (!_isPhoneLogin) _buildRememberMe(),
                      const SizedBox(height: 6),
                      if (!_isPhoneLogin) _buildForgotPassword(),
                      const SizedBox(height: 16),
                      const AuthDivider(text: 'OR'),
                      const SizedBox(height: 16),
                      _buildSignupLink(),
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
    'Sign In',
    style: AppTextStyles.authTitle.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    ),
  );

  Widget _buildLoginToggle() => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _isPhoneLogin = false;
                _otpSent = false;
                _otpController.clear();
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: !_isPhoneLogin
                    ? Theme.of(context).colorScheme.primary
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Email',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: !_isPhoneLogin
                      ? Colors.white
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: !_isPhoneLogin
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _isPhoneLogin = true;
                _otpSent = false;
                _otpController.clear();
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: _isPhoneLogin
                    ? Theme.of(context).colorScheme.primary
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Phone',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: _isPhoneLogin
                      ? Colors.white
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: _isPhoneLogin ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildForm() => Column(
    children: [
      if (!_isPhoneLogin)
        AuthTextField(
          label: 'Email Address',
          hint: 'Enter your email',
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          validator: (final value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email';
            }
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return 'Please enter a valid email';
            }
            return null;
          },
        )
      else
        AuthTextField(
          label: 'Phone Number',
          hint: 'Enter your phone number',
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          autofillHints: const [AutofillHints.telephoneNumber],
          validator: (final value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your phone number';
            }
            final cleanedValue = value.replaceAll(RegExp(r'[\s\-\(\)]'), '');
            if (cleanedValue.isEmpty) {
              return 'Please enter your phone number';
            }
            if (!RegExp(r'^\d{10}$').hasMatch(cleanedValue)) {
              return 'Phone number must be exactly 10 digits';
            }
            return null;
          },
        ),
      const SizedBox(height: 16),
      if (_isPhoneLogin && _otpSent) ...[
        AuthTextField(
          label: 'OTP Code',
          hint: 'Enter 6-digit OTP',
          controller: _otpController,
          keyboardType: TextInputType.number,
          maxLength: 6,
          textInputAction: TextInputAction.done,
          validator: (final value) {
            if (value == null || value.isEmpty) {
              return 'Please enter the OTP';
            }
            if (value.length != 6) {
              return 'OTP must be 6 digits';
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        BlocBuilder<AuthBloc, dynamic>(
          builder: (final context, final state) => AuthButton(
            text: 'Verify OTP',
            onPressed: state is AuthLoading ? null : _verifyOTP,
            isLoading: state is AuthLoading,
          ),
        ),
      ] else if (!_isPhoneLogin)
        AuthTextField(
          label: 'Password',
          hint: 'Enter your password',
          controller: _passwordController,
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.password],
          onSubmitted: (_) => _handleLogin(),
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
              return 'Please enter your password';
            }
            if (value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
          },
        ),
    ],
  );

  Widget _buildLoginButton() => BlocBuilder<AuthBloc, dynamic>(
    builder: (final context, final state) => AuthButton(
      text: _isPhoneLogin ? 'Send OTP' : 'Sign In',
      onPressed: state is AuthLoading ? null : _handleLogin,
      isLoading: state is AuthLoading,
    ),
  );

  Widget _buildRememberMe() => Row(
    children: [
      Checkbox(
        value: _rememberMe,
        onChanged: (final value) {
          setState(() {
            _rememberMe = value ?? false;
          });
        },
        activeColor: Theme.of(context).colorScheme.primary,
      ),
      const SizedBox(width: 8),
      Text(
        'Remember me',
        style: AppTextStyles.bodyMedium.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );

  Widget _buildResendOTP() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        "Didn't receive OTP? ",
        style: AppTextStyles.bodyMedium.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      TextButton(
        onPressed: _sendOTP,
        child: Text(
          'Resend',
          style: AppTextStyles.linkText.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    ],
  );

  Widget _buildForgotPassword() => Align(
    alignment: Alignment.centerRight,
    child: TextButton(
      onPressed: () => context.go('/forgot-password'),
      child: Text(
        'Forgot Password?',
        style: AppTextStyles.linkText.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    ),
  );

  Widget _buildSignupLink() => Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    margin: const EdgeInsets.only(bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: AppTextStyles.bodyMedium.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: () => context.go('/signup'),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          ),
          child: Text(
            'Sign Up',
            style: AppTextStyles.linkText.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}
