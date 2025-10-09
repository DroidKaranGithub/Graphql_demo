import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/password_update_page/password_update_state.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PasswordUpdateViewModel extends StateNotifier<PasswordUpdateState> {
  PasswordUpdateViewModel(
    this._descopeService,
  ) : super(const PasswordUpdateState());

  final DescopeService _descopeService;

  void updateCurrentPassword(String currentPassword) {
    final currentPasswordError = _validateCurrentPassword(currentPassword);
    state = state.copyWith(
      currentPassword: currentPassword,
      currentPasswordError: currentPasswordError,
    );
  }

  void showCurrentPassword({required bool isVisible}) {
    state = state.copyWith(
      showCurrentPassword: isVisible,
      showNewPassword: state.showNewPassword,
      showConfirmPassword: state.showConfirmPassword,
    );
  }

  void showNewPassword({required bool isVisible}) {
    state = state.copyWith(
      showCurrentPassword: state.showCurrentPassword,
      showNewPassword: isVisible,
      showConfirmPassword: state.showConfirmPassword,
    );
  }

  void showConfirmPassword({required bool isVisible}) {
    state = state.copyWith(
      showCurrentPassword: state.showCurrentPassword,
      showNewPassword: state.showNewPassword,
      showConfirmPassword: isVisible,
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
    if (context.mounted) {
      await changePassword(context);
    }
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
    if (newPassword == state.currentPassword) {
      return '''
Your new password cannot be the same as your current password. Please choose a different one.''';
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

  Future<void> changePassword(BuildContext context) async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      await _descopeService.changePassword(
        context,
        state.currentPassword,
        state.newPassword,
      );
      state = state.copyWith(isLoading: false);
      AppLogger.info('CHANGE PASSWORD VIEWMODEL -> ${state.isLoading}');
    } catch (e) {
      AppLogger.error('Error on Change Password: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}

final passwordUpdateViewModelProvider = StateNotifierProvider.autoDispose<
    PasswordUpdateViewModel, PasswordUpdateState>((ref) {
  final descopeService = ref.read(descopeServiceProvider);
  return PasswordUpdateViewModel(descopeService);
});
