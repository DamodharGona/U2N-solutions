import 'package:equatable/equatable.dart';

import 'user.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  const AuthAuthenticated({required this.user, required this.token});

  final User user;
  final String token;

  @override
  List<Object?> get props => [user, token];
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  const AuthError({required this.message, this.code});

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

class AuthEmailVerificationPending extends AuthState {
  const AuthEmailVerificationPending({required this.email});

  final String email;

  @override
  List<Object?> get props => [email];
}

class AuthPasswordResetSent extends AuthState {
  const AuthPasswordResetSent({required this.email});

  final String email;

  @override
  List<Object?> get props => [email];
}

class AuthOTPSent extends AuthState {
  const AuthOTPSent({required this.phoneNumber});

  final String phoneNumber;

  @override
  List<Object?> get props => [phoneNumber];
}

class AuthOTPVerificationFailed extends AuthState {
  const AuthOTPVerificationFailed({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
