import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MFASelectViewModel extends StateNotifier<MFASelectState> {
  MFASelectViewModel() : super(const MFASelectState());
  

  void selectMethod(String method) {
    state = state.copyWith(selectedMethod: method);
  }
  

  Future<void> sendCode() async {

    await Future<void>.delayed(const Duration(seconds: 1));
  }
}


final mfaSelectViewModelProvider =
    StateNotifierProvider<MFASelectViewModel, MFASelectState>((ref) {
  return MFASelectViewModel();
});
