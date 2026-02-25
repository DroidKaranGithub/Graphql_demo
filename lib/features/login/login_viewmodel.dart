import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/login/login_state.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository_impl.dart';
import 'package:flutter_avatar_connex/repositories/user/user_repository.dart';
import 'package:flutter_avatar_connex/repositories/user/user_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginViewModel extends StateNotifier<LoginState> {
  LoginViewModel(
    this._authRepository,
    this._userRepository,
  ) : super(
          const LoginState(),
        );

  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  void updateUsername(String username) {
    final usernameError = _validateUsername(username);
    state = state.copyWith(
      username: username,
      usernameError: usernameError,
      errorType: LoginErrorType.none,
      errorMessage: '',
    );
  }

  void updatePassword(String password) {
    final passwordError = _validatePassword(password);
    state = state.copyWith(
      password: password,
      passwordError: passwordError,
      errorType: LoginErrorType.none,
      errorMessage: '',
    );
  }

  Future<bool> login(BuildContext context) async {
    // Validate all fields before login
    final usernameError = _validateUsername(state.username);
    final passwordError = _validatePassword(state.password);

    if (usernameError.isNotEmpty || passwordError.isNotEmpty) {
      state = state.copyWith(
        usernameError: usernameError,
        passwordError: passwordError,
      );
      return false;
    }

    state = state.copyWith(isLoading: true);

    final result = await _authRepository.login(
      username: state.username,
      password: state.password,
    );

    if (result['success'] == true && result['userData'] != null) {
      // Save user profile data
      _userRepository
          .setUserProfile(result['userData'] as Map<String, dynamic>);

      state = state.copyWith(
        isLoading: false,
        errorType: LoginErrorType.none,
        errorMessage: '',
      );
      if (context.mounted) {
        context.go(RoutePath.welcome);
      }
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        errorType: LoginErrorType.passwordError,
        errorMessage: result['message'] as String? ?? 'Login failed',
      );
      return false;
    }
  }

  void resetError() {
    state = state.copyWith(errorType: LoginErrorType.none, errorMessage: '');
  }

  void forgotPassword(BuildContext context) {
    if (context.mounted) {}
  }

  void signInWithGoogle(BuildContext context) {
    if (context.mounted) {}
  }

  void signInWithApple(BuildContext context) {
    if (context.mounted) {}
  }

  // Validation methods
  String _validateUsername(String username) {
    if (username.trim().isEmpty) {
      return 'Username or email is required';
    }

    // Check if it's an email format
    if (username.contains('@')) {
      final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
      if (!emailRegex.hasMatch(username.trim())) {
        return 'Please enter a valid email address';
      }
    }

    return '';
  }

  String _validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return '';
  }
}

final loginViewModelProvider =
    StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final userRepository = ref.watch(userRepositoryProvider);
  return LoginViewModel(authRepository, userRepository);
});
