import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/auth_state.dart' as entities;
import '../../../domain/repositories/auth_repository.dart';
import 'auth_event.dart';

class AuthBloc extends Bloc<AuthEvent, entities.AuthState> {
  AuthBloc({required final AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const entities.AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthSignupRequested>(_onAuthSignupRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthPasswordResetRequested>(_onAuthPasswordResetRequested);
    on<AuthEmailVerificationRequested>(_onAuthEmailVerificationRequested);
    on<AuthOTPSendRequested>(_onAuthOTPSendRequested);
    on<AuthOTPVerifyRequested>(_onAuthOTPVerifyRequested);
    on<AuthStateChanged>(_onAuthStateChanged);
  }

  final AuthRepository _authRepository;

  Future<void> _onAuthCheckRequested(
    final AuthCheckRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        final token = await _authRepository.getToken();
        emit(entities.AuthAuthenticated(user: user, token: token ?? ''));
      } else {
        emit(const entities.AuthUnauthenticated());
      }
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthLoginRequested(
    final AuthLoginRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      final result = await _authRepository.login(
        email: event.email,
        password: event.password,
      );

      if (result.user.isEmailVerified) {
        emit(
          entities.AuthAuthenticated(user: result.user, token: result.token),
        );
      } else {
        emit(entities.AuthEmailVerificationPending(email: event.email));
      }
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthSignupRequested(
    final AuthSignupRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      await _authRepository.signup(
        email: event.email,
        password: event.password,
        name: event.name,
      );

      emit(entities.AuthEmailVerificationPending(email: event.email));
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthLogoutRequested(
    final AuthLogoutRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      await _authRepository.logout();
      emit(const entities.AuthUnauthenticated());
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthPasswordResetRequested(
    final AuthPasswordResetRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      await _authRepository.sendPasswordResetEmail(event.email);
      emit(entities.AuthPasswordResetSent(email: event.email));
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthEmailVerificationRequested(
    final AuthEmailVerificationRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      await _authRepository.sendEmailVerification(event.email);
      emit(entities.AuthEmailVerificationPending(email: event.email));
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthStateChanged(
    final AuthStateChanged event,
    final Emitter<entities.AuthState> emit,
  ) async {
    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        final token = await _authRepository.getToken();
        emit(entities.AuthAuthenticated(user: user, token: token ?? ''));
      } else {
        emit(const entities.AuthUnauthenticated());
      }
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthOTPSendRequested(
    final AuthOTPSendRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      await _authRepository.sendOTP(event.phoneNumber);
      emit(entities.AuthOTPSent(phoneNumber: event.phoneNumber));
    } catch (e) {
      emit(entities.AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthOTPVerifyRequested(
    final AuthOTPVerifyRequested event,
    final Emitter<entities.AuthState> emit,
  ) async {
    emit(const entities.AuthLoading());

    try {
      final result = await _authRepository.verifyOTPAndLogin(
        phoneNumber: event.phoneNumber,
        otpCode: event.otpCode,
      );

      emit(entities.AuthAuthenticated(user: result.user, token: result.token));
    } catch (e) {
      emit(entities.AuthOTPVerificationFailed(message: e.toString()));
    }
  }
}
