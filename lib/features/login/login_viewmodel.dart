import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/login/login_state.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginViewModel extends StateNotifier<LoginState> {
  LoginViewModel(this._authRepository) : super(const LoginState());

  final AuthRepository _authRepository;

  void updateUsername(String username) {
    state = state.copyWith(
        username: username, errorType: LoginErrorType.none, errorMessage: '');
  }

  void updatePassword(String password) {
    state = state.copyWith(
        password: password, errorType: LoginErrorType.none, errorMessage: '');
  }

  Future<void> login(BuildContext context) async {
    state = state.copyWith(isLoading: true);

    final result = await _authRepository.login(
      username: state.username,
      password: state.password,
    );

    if (result['success'] == true) {
      state = state.copyWith(
        isLoading: false,
        errorType: LoginErrorType.none,
        errorMessage: '',
      );
      if (context.mounted) {
        context.go('/welcome');
      }
    } else {
      state = state.copyWith(
        isLoading: false,
        errorType: LoginErrorType.passwordError,
        errorMessage: result['message'] as String? ?? 'Login failed',
      );
    }
  }

  void resetError() {
    state = state.copyWith(errorType: LoginErrorType.none, errorMessage: '');
  }

  void forgotPassword(BuildContext context) {
    if (context.mounted) {
      // context.go('/reset-password');
    }
  }

  void signInWithGoogle(BuildContext context) {
    if (context.mounted) {
      // context.go('/otp');
    }
  }

  void signInWithApple(BuildContext context) {
    if (context.mounted) {
      // context.go('/otp');
    }
  }
}

final loginViewModelProvider =
    StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return LoginViewModel(authRepository);
});
