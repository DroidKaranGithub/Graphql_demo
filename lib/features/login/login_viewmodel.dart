import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/login/login_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginViewModel extends StateNotifier<LoginState> {
  LoginViewModel() : super(const LoginState());

  void updateUsername(String username) {
    state = state.copyWith(username: username, errorType: LoginErrorType.none, errorMessage: '');
  }

  void updatePassword(String password) {
    state = state.copyWith(password: password, errorType: LoginErrorType.none, errorMessage: '');
  }

  Future<void> login(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    
    await Future<void>.delayed(const Duration(seconds: 1));
    
    if (state.username == 'abc' && state.password == '12345678') {
      state = state.copyWith(
        isLoading: false,
        errorType: LoginErrorType.passwordError,
        errorMessage: 'Incorrect Password',
      );
    } else if (state.username == 'cde' && state.password == '12345667') {
      state = state.copyWith(
        isLoading: false,
        errorType: LoginErrorType.accountLocked,
        errorMessage: 'Your account has been locked out for 15 minutes due to multiple failed login attempts.',
      );
    } else if (state.username.isNotEmpty && state.password.length >= 8) {
      state = state.copyWith(isLoading: false, errorType: LoginErrorType.none, errorMessage: '');
      if (context.mounted) {
        context.go('/otp');
      }
    } else {
      state = state.copyWith(
        isLoading: false,
        errorType: LoginErrorType.passwordError,
        errorMessage: 'Please enter valid credentials',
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

final loginViewModelProvider = StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  return LoginViewModel();
});
