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
  LoginViewModel(this._authRepository, this._userRepository)
      : super(
          const LoginState(),
        );

  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  void updateUsername(String username) {
    state = state.copyWith(
      username: username,
      errorType: LoginErrorType.none,
      errorMessage: '',
    );
  }

  void updatePassword(String password) {
    state = state.copyWith(
      password: password,
      errorType: LoginErrorType.none,
      errorMessage: '',
    );
  }

  Future<bool> login(BuildContext context) async {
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
}

final loginViewModelProvider =
    StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final userRepository = ref.watch(userRepositoryProvider);
  return LoginViewModel(authRepository, userRepository);
});
