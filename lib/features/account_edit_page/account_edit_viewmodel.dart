import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/account_edit_page/account_edit_state.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountEditViewModel extends StateNotifier<AccountEditState> {
  AccountEditViewModel(
    this._ref,
    this._graphQLService,
  ) : super(const AccountEditState());

  final GraphQLService _graphQLService;
  final Ref _ref;
  final userNameController = TextEditingController();
  final displayNameController = TextEditingController();
  final emailNameController = TextEditingController();
  final phoneNumberNameController = TextEditingController();

  Query$Me$me? loginUserData;
  Future<void> init() async {
    _ref.keepAlive();
    loginUserData = await _ref.watch(userProvider);
    if (loginUserData != null && loginUserData!.interests != null) {
      initializeData(
        userName: '@${loginUserData?.firstName}',
        profileImagePath: loginUserData?.profileImagePath ?? '',
        displayName:
            '''${loginUserData?.firstName} ${loginUserData?.lastName}''',
        email: loginUserData?.email ?? '',
        phoneNumber: loginUserData?.phoneNumber ?? '',
      );
      userNameController.text = '@${loginUserData?.firstName}';
      displayNameController.text =
          '''${loginUserData?.firstName} ${loginUserData?.lastName}''';
      emailNameController.text = loginUserData?.email ?? '';
      phoneNumberNameController.text = loginUserData?.phoneNumber ?? '';
    }
  }

  @override
  void dispose() {
    AppLogger.info('AccountEditViewModel disposed');
    userNameController.dispose();
    displayNameController.dispose();
    emailNameController.dispose();
    phoneNumberNameController.dispose();
    super.dispose();
  }

  void initializeData({
    required String profileImagePath,
    required String userName,
    required String displayName,
    required String email,
    required String phoneNumber,
  }) {
    state = state.copyWith(
      profileImagePath: profileImagePath,
      userName: userName,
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

  void setProfileImage(String path, BuildContext context) {
    state = state.copyWith(profileImagePath: path);
    updateFanUserProfileImage(context);
  }

  Future<bool> updateFanUserProfileImage(BuildContext context) async {
    try {
      if (!mounted) return false;
      state = state.copyWith(isLoading: true);
      final updateProfileResonse = await _graphQLService.updateFanProfileImage(
        profileImagePath: state.profileImagePath,
      );
      if (updateProfileResonse?.updateProfileImage?.success ?? false) {
        AppLogger.info(
          'VIEWMODEL RESPONSE DATA ${updateProfileResonse?.updateProfileImage}',
        );
        if (context.mounted) {
          await _ref.read(userProvider.notifier).updateProfileImage(
                updateProfileResonse!.updateProfileImage!.imageUrl!,
              );
        }

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 3),
              content: Text(
                updateProfileResonse?.updateProfileImage?.message ??
                    'Profile image updated successfully',
              ),
            ),
          );
        }
      } else {
        AppLogger.error('Update Profile Image failed', 'DESCOPE');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 3),
              content: Text(
                updateProfileResonse?.updateProfileImage?.message ??
                    'Update profile image failed',
              ),
            ),
          );
        }
      }
      if (!mounted) return false;
      state = state.copyWith(isLoading: false);
      // For now, always return true for demo
      return true;
    } catch (e) {
      AppLogger.error('Update Profile Image error', 'USER', e);
      rethrow;
    } finally {
      if (mounted) {
        state = state.copyWith(isLoading: false);
      }
    }
  }
}

final accountEditViewModelProvider =
    StateNotifierProvider.autoDispose<AccountEditViewModel, AccountEditState>(
        (ref) {
  final graphQLService = ref.read(graphqlServiceProvider);

  return AccountEditViewModel(
    ref,
    graphQLService,
  )..init();
});
