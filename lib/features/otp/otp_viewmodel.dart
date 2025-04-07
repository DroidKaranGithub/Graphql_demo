import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/otp/otp_state.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OtpViewModel extends StateNotifier<OtpState> {
  final AuthRepository _authRepository;

  OtpViewModel(this._authRepository) : super(const OtpState());

  void setEmail(String email) {
    state = state.copyWith(email: email);
  }

  void updateOtpDigit(int index, String digit) {
    if (index < 0 || index >= 6) return;

    final newOtpCode = List<String>.from(state.otpCode);
    newOtpCode[index] = digit;
    state = state.copyWith(otpCode: newOtpCode);
  }

  void setError(String message) {
    state = state.copyWith(hasError: true, errorMessage: message);
  }

  void clearError() {
    state = state.copyWith(hasError: false, errorMessage: '');
  }

  Future<void> verifyOtp(BuildContext context) async {
    final fullCode = state.fullOtpCode;
    final otpType = _authRepository.otpType;
    var response = false;

    if (otpType == 'email') {
      response = await _authRepository.verifyEmailOtp(
        loginId: 'nat.chung1@gmail.com',
        code: fullCode,
      );
    } else {
      response = await _authRepository.verifySmsOtp(
        loginId: 'nat.chung1@gmail.com',
        code: fullCode,
      );
    }

    if (response) {
      state = state.copyWith(hasError: false, errorMessage: '');
      // Show success dialog
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Success'),
            content: const Text('OTP verification successful.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  context.pop();
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    } else {
      setError('Invalid OTP code. Please try again.');
      // Show failure dialog
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Failed'),
            content: const Text('OTP verification failed. Please try again.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                  // Clear OTP code
                  state = state.copyWith(
                    otpCode: List.filled(6, ''),
                  );
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }
}

final otpViewModelProvider =
    StateNotifierProvider<OtpViewModel, OtpState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return OtpViewModel(authRepository);
});
