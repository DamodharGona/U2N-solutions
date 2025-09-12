import '../entities/user.dart';

class AuthResult {
  const AuthResult({required this.user, required this.token});

  final User user;
  final String token;
}

abstract class AuthRepository {
  /// Get the current authenticated user
  Future<User?> getCurrentUser();

  /// Get the current authentication token
  Future<String?> getToken();

  /// Login with email and password
  Future<AuthResult> login({
    required final String email,
    required final String password,
  });

  /// Sign up with email, password, and name
  Future<AuthResult> signup({
    required final String email,
    required final String password,
    required final String name,
  });

  /// Logout the current user
  Future<void> logout();

  /// Send password reset email
  Future<void> sendPasswordResetEmail(final String email);

  /// Send email verification
  Future<void> sendEmailVerification(final String email);

  /// Verify email with code
  Future<void> verifyEmail(final String code);

  /// Check if user is authenticated
  Future<bool> isAuthenticated();

  /// Refresh authentication token
  Future<String> refreshToken();

  /// Send OTP to phone number
  Future<void> sendOTP(final String phoneNumber);

  /// Verify OTP and login with phone number
  Future<AuthResult> verifyOTPAndLogin({
    required final String phoneNumber,
    required final String otpCode,
  });
}
