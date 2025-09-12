import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl();

  User? _currentUser;
  String? _currentToken;

  @override
  Future<User?> getCurrentUser() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return _currentUser;
  }

  @override
  Future<String?> getToken() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 200));
    return _currentToken;
  }

  @override
  Future<AuthResult> login({
    required final String email,
    required final String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock validation
    if (email == 'test@example.com' && password == 'password123') {
      final user = User.create(
        id: '1',
        email: email,
        name: 'Test User',
      ).copyWith(isEmailVerified: true);
      const token = 'mock_jwt_token_12345';

      _currentUser = user;
      _currentToken = token;

      return AuthResult(user: user, token: token);
    } else {
      throw Exception('Invalid email or password');
    }
  }

  @override
  Future<AuthResult> signup({
    required final String email,
    required final String password,
    required final String name,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock validation
    if (email.isNotEmpty && password.length >= 8 && name.isNotEmpty) {
      final user = User.create(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: name,
      );
      const token = 'mock_jwt_token_signup';

      _currentUser = user;
      _currentToken = token;

      return AuthResult(user: user, token: token);
    } else {
      throw Exception('Invalid signup data');
    }
  }

  @override
  Future<void> logout() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
    _currentToken = null;
  }

  @override
  Future<void> sendPasswordResetEmail(final String email) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock validation
    if (email.isNotEmpty && email.contains('@')) {
      // Success - email sent
      return;
    } else {
      throw Exception('Invalid email address');
    }
  }

  @override
  Future<void> sendEmailVerification(final String email) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock validation
    if (email.isNotEmpty && email.contains('@')) {
      // Success - verification email sent
      return;
    } else {
      throw Exception('Invalid email address');
    }
  }

  @override
  Future<void> verifyEmail(final String code) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock validation
    if (code == '123456') {
      if (_currentUser != null) {
        _currentUser = _currentUser!.copyWith(isEmailVerified: true);
      }
      return;
    } else {
      throw Exception('Invalid verification code');
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 200));
    return _currentUser != null && _currentToken != null;
  }

  @override
  Future<String> refreshToken() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (_currentUser != null) {
      const newToken = 'refreshed_mock_jwt_token_12345';
      _currentToken = newToken;
      return newToken;
    } else {
      throw Exception('No authenticated user');
    }
  }

  @override
  Future<void> sendOTP(final String phoneNumber) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock validation
    if (phoneNumber.isNotEmpty && phoneNumber.length == 10) {
      // Success - OTP sent
      return;
    } else {
      throw Exception('Invalid phone number');
    }
  }

  @override
  Future<AuthResult> verifyOTPAndLogin({
    required final String phoneNumber,
    required final String otpCode,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock validation
    if (otpCode == '123456') {
      final user = User.create(
        id: '1',
        email: '$phoneNumber@phone.com', // Generate email from phone
        name: 'Phone User',
      ).copyWith(isEmailVerified: true);
      const token = 'mock_jwt_token_otp_12345';

      _currentUser = user;
      _currentToken = token;

      return AuthResult(user: user, token: token);
    } else {
      throw Exception('Invalid OTP code');
    }
  }
}
