import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_state.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MFASelectViewModel extends StateNotifier<MFASelectState> {
  MFASelectViewModel(this._authRepository) : super(const MFASelectState());
  final AuthRepository _authRepository;

  void selectMethod(String method) {
    state = state.copyWith(selectedMethod: method);
  }

  Future<void> sendCode(BuildContext context) async {
    var response = false;
    _authRepository.setOtpType(state.selectedMethod);
    if (state.selectedMethod == 'email') {
      response =
          await _authRepository.sendEmailOtp(loginId: 'nat.chung1@gmail.com');
    } else if (state.selectedMethod == 'sms') {
      response =
          await _authRepository.sendSmsOtp(loginId: 'nat.chung1@gmail.com');
    }

    if (response == true) {
      context.replace(RoutePath.otp);
    }
  }
}

final mfaSelectViewModelProvider =
    StateNotifierProvider<MFASelectViewModel, MFASelectState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return MFASelectViewModel(authRepository);
});
