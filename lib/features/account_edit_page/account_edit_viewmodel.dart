import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/account_edit_page/account_edit_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountEditViewModel extends StateNotifier<AccountEditState> {
  AccountEditViewModel() : super(const AccountEditState());

  final displayNameController = TextEditingController();
  final emailNameController = TextEditingController();
  final phoneNumberNameController = TextEditingController();

  void initializeData({
    required String displayName,
    required String email,
    required String phoneNumber,
  }) {
    state = state.copyWith(
      displayName: displayName,
      email: email,
      phoneNumber: phoneNumber,
    );
  }

  void updateDisplayName(String displayName) {
    final displayNameError = _validateDisplayName(displayName);
    state = state.copyWith(
      displayName: displayName,
      displayNameError: displayNameError,
    );
  }

  void updateEmail(String email) {
    final emailError = _validateEmail(email);
    state = state.copyWith(
      email: email,
      emailError: emailError,
    );
  }

  void updatePhoneNumber(String phoneNumber) {
    final phoneNumberError = _validatePhoneNumber(phoneNumber);
    state = state.copyWith(
      phoneNumber: phoneNumber,
      phoneNumberError: phoneNumberError,
    );
  }

  Future<bool> saveAccountInfo(BuildContext context) async {
    // Validate all fields before saving
    final displayNameError = _validateDisplayName(state.displayName);
    final emailError = _validateEmail(state.email);
    final phoneNumberError = _validatePhoneNumber(state.phoneNumber);

    if (displayNameError.isNotEmpty ||
        emailError.isNotEmpty ||
        phoneNumberError.isNotEmpty) {
      state = state.copyWith(
        displayNameError: displayNameError,
        emailError: emailError,
        phoneNumberError: phoneNumberError,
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
  String _validateDisplayName(String displayName) {
    if (displayName.trim().isEmpty) {
      return 'Display name is required';
    }
    if (displayName.trim().length < 2) {
      return 'Display name must be at least 2 characters';
    }
    if (displayName.trim().length > 50) {
      return 'Display name must be less than 50 characters';
    }
    return '';
  }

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

  String _validatePhoneNumber(String phoneNumber) {
    if (phoneNumber.trim().isEmpty) {
      return 'Phone number is required';
    }

    // Remove all non-digit characters for validation
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.length < 7) {
      return 'Phone number must be at least 7 digits';
    }

    if (digitsOnly.length > 15) {
      return 'Phone number must be less than 15 digits';
    }

    return '';
  }
}

final accountEditViewModelProvider =
    StateNotifierProvider<AccountEditViewModel, AccountEditState>((ref) {
  return AccountEditViewModel();
});
