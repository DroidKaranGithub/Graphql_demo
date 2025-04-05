import 'package:flutter_avatar_connex/features/otp/otp_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpViewModel extends StateNotifier<OtpState> {
  OtpViewModel() : super(const OtpState());
}

final otpViewModelProvider = StateNotifierProvider<OtpViewModel, OtpState>((ref) {
  return OtpViewModel();
});
