import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/password_update_page/password_update_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PasswordUpdateViewModel extends StateNotifier<PasswordUpdateState> {
  PasswordUpdateViewModel() : super(const PasswordUpdateState());

  void updateCurrentPassword(String currentPassword) {
    final currentPasswordError = _validateCurrentPassword(currentPassword);
    state = state.copyWith(
      currentPassword: currentPassword,
      currentPasswordError: currentPasswordError,
    );
  }

  void updateNewPassword(String newPassword) {
    final newPasswordError = _validateNewPassword(newPassword);
    // Also validate confirm password if it exists
    String? confirmPasswordError;
    if (state.confirmPassword.isNotEmpty) {
      confirmPasswordError = _validateConfirmPassword(
        newPassword, 
        state.confirmPassword,
      );
    }
    
    state = state.copyWith(
      newPassword: newPassword,
      newPasswordError: newPasswordError,
      confirmPasswordError: confirmPasswordError,
    );
  }

  void updateConfirmPassword(String confirmPassword) {
    final confirmPasswordError = _validateConfirmPassword(
      state.newPassword, 
      confirmPassword,
    );
    state = state.copyWith(
      confirmPassword: confirmPassword,
      confirmPasswordError: confirmPasswordError,
    );
  }

  Future<bool> updatePassword(BuildContext context) async {
    // Validate all fields before update
    final currentPasswordError = 
        _validateCurrentPassword(state.currentPassword);
    final newPasswordError = _validateNewPassword(state.newPassword);
    final confirmPasswordError = _validateConfirmPassword(
      state.newPassword, 
      state.confirmPassword,
    );
    if (currentPasswordError.isNotEmpty || 
        newPasswordError.isNotEmpty || 
        confirmPasswordError.isNotEmpty) {
      state = state.copyWith(
        currentPasswordError: currentPasswordError,
        newPasswordError: newPasswordError,
        confirmPasswordError: confirmPasswordError,
      );
      return false;
    }
    state = state.copyWith(isLoading: true);

    await Future<void>.delayed(const Duration(seconds: 2)); // Simulate API call
    
    state = state.copyWith(isLoading: false);
    
    // For now, always return true for demo
    return true;
  }

  // Validation methods
  String _validateCurrentPassword(String currentPassword) {
    if (currentPassword.isEmpty) {
      return 'Current password is required';
    }
    return '';
  }

  String _validateNewPassword(String newPassword) {
    if (newPassword.isEmpty) {
      return 'New password is required';
    }
    if (newPassword.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$').hasMatch(newPassword)) {
      return 'Password must contain uppercase, lowercase, and number';
    }
    // Check if new password is different from current password
    if (newPassword == state.currentPassword) {
      return 'New password must be different from current password';
    }
    return '';
  }

  String _validateConfirmPassword(String newPassword, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }
    if (newPassword != confirmPassword) {
      return 'Passwords do not match';
    }
    return '';
  }
}

final passwordUpdateViewModelProvider =
    StateNotifierProvider<PasswordUpdateViewModel, PasswordUpdateState>((ref) {
  return PasswordUpdateViewModel();
});
