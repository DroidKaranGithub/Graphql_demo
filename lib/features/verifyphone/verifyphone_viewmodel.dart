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
    final currentOtp = state.otpCode.padRight(6, ' ').split('');
    currentOtp[index] = digit;
    final newOtp = currentOtp.join('').trim();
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
    // 模擬發送驗證碼
    state = state.copyWith(isLoading: true);
    
    // 這裡會有實際的 API 調用，現在只是模擬
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(
        isLoading: false,
        currentStep: 3, // 進入驗證碼輸入頁面
      );
    });
  }

  void verifyOtp() {
    // 模擬驗證 OTP
    state = state.copyWith(isLoading: true);
    
    // 這裡會有實際的 API 調用，現在只是模擬
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(
        isLoading: false,
        currentStep: 5, // 進入成功頁面
        isSuccess: true,
      );
    });
  }

  void skipPhoneVerification() {
    // 跳過電話驗證
    // 實際應用中可能需要更新用戶設置或其他邏輯
  }
}
