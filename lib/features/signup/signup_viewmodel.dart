import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/signup/signup_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupViewModel extends StateNotifier<SignupState> {
  SignupViewModel() : super(const SignupState());

  void updateEmail(String email) {
    final emailError = _validateEmail(email);
    state = state.copyWith(
      email: email,
      emailError: emailError,
    );
  }

  void updatePassword(String password) {
    final passwordError = _validatePassword(password);
    // Also validate confirm password if it exists
    String? confirmPasswordError;
    if (state.confirmPassword.isNotEmpty) {
      confirmPasswordError = _validateConfirmPassword(
        password,
        state.confirmPassword,
      );
    }

    state = state.copyWith(
      password: password,
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
    );
  }

  void updateConfirmPassword(String confirmPassword) {
    final confirmPasswordError = _validateConfirmPassword(
      state.password,
      confirmPassword,
    );
    state = state.copyWith(
      confirmPassword: confirmPassword,
      confirmPasswordError: confirmPasswordError,
    );
  }

  Future<bool> signup(BuildContext context) async {
    // Validate all fields before signup
    final emailError = _validateEmail(state.email);
    final passwordError = _validatePassword(state.password);
    final confirmPasswordError = _validateConfirmPassword(
      state.password,
      state.confirmPassword,
    );

    if (emailError.isNotEmpty ||
        passwordError.isNotEmpty ||
        confirmPasswordError.isNotEmpty) {
      state = state.copyWith(
        emailError: emailError,
        passwordError: passwordError,
        confirmPasswordError: confirmPasswordError,
      );
      return false;
    }

    state = state.copyWith(isLoading: true);

    // (signup): Implement actual signup API call
    await Future<void>.delayed(const Duration(seconds: 2)); // Simulate API call

    state = state.copyWith(isLoading: false);

    // For now, always return true for demo
    return true;
  }

  // Validation methods
  String _validateEmail(String email) {
    if (email.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(email.trim())) {
      return 'Please enter a valid email address';
    }

    return '';
  }

  String _validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password is required';
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$').hasMatch(password)) {
      return 'Password must contain uppercase, lowercase, and number';
    }
    return '';
  }

  String _validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    return '';
  }
}

final signupViewModelProvider =
    StateNotifierProvider<SignupViewModel, SignupState>((ref) {
  return SignupViewModel();
});
