import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_state.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository_impl.dart';
import 'package:flutter_avatar_connex/repositories/user/user_repository.dart';
import 'package:flutter_avatar_connex/repositories/user/user_repository_impl.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MFASelectViewModel extends StateNotifier<MFASelectState> {
  MFASelectViewModel(this._authRepository, this._userRepository)
      : super(const MFASelectState()) {
    _initializeState();
  }

  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  void _initializeState() {
    final userProfile = _userRepository.userProfile;
    if (userProfile != null) {
      state = state.copyWith(
        email: userProfile.maskedLoginId,
        phone: userProfile.maskedPhone,
      );
    }
  }

  void selectMethod(String method) {
    state = state.copyWith(selectedMethod: method);
  }

  Future<void> sendCode(BuildContext context) async {
    var response = false;
    _authRepository.setOtpType(state.selectedMethod);

    final userProfile = _userRepository.userProfile;
    if (userProfile == null) {
      // Handle case where user profile is not available
      return;
    }

    if (state.selectedMethod == 'email') {
      response =
          await _authRepository.sendEmailOtp(loginId: userProfile.loginId);
    } else if (state.selectedMethod == 'sms') {
      response = await _authRepository.sendSmsOtp(loginId: userProfile.loginId);
    } else if (state.selectedMethod == 'totp') {
      // TOTP doesn't need to send verification code, directly set as success
      // and navigate to OTP page
      response = true;
    }

    if (response == true) {
      navigatorKey.currentContext!.replace(RoutePath.otp);
    }
  }
}

final mfaSelectViewModelProvider =
    StateNotifierProvider<MFASelectViewModel, MFASelectState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final userRepository = ref.watch(userRepositoryProvider);
  return MFASelectViewModel(authRepository, userRepository);
});
