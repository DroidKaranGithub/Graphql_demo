import 'package:flutter_avatar_connex/features/verifyphone/verifyphone_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final verifyPhoneViewModelProvider =
    StateNotifierProvider<VerifyPhoneViewModel, VerifyPhoneState>(
  (ref) => VerifyPhoneViewModel(),
);

class VerifyPhoneViewModel extends StateNotifier<VerifyPhoneState> {
  VerifyPhoneViewModel() : super(VerifyPhoneState());

  void updatePhoneNumber(String phoneNumber) {
    state = state.copyWith(phoneNumber: phoneNumber);
  }

  void updateOtpCode(String otpCode) {
    state = state.copyWith(otpCode: otpCode);
  }

  void updateOtpDigit(int index, String digit) {
    final currentOtp = state.otpCode.padRight(6).split('');
    currentOtp[index] = digit;
    final newOtp = currentOtp.join().trim();
    state = state.copyWith(otpCode: newOtp);
  }

  void nextStep() {
    if (state.currentStep < 5) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void sendPhoneVerification() {
    // Simulate sending verification code
    state = state.copyWith(isLoading: true);
    
    // Actual API call would go here, currently just simulating
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(
        isLoading: false,
        currentStep: 3, // Enter verification code input page
      );
    });
  }

  void verifyOtp() {
    // Simulate OTP verification
    state = state.copyWith(isLoading: true);
    
    // Actual API call would go here, currently just simulating
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(
        isLoading: false,
        currentStep: 5, // Enter success page
        isSuccess: true,
      );
    });
  }

  void skipPhoneVerification() {
    // Skip phone verification
    // In actual application, may need to update user settings or other logic
  }
}
