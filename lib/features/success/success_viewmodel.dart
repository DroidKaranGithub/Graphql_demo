import 'package:flutter_avatar_connex/features/success/success_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final successViewModelProvider =
    StateNotifierProvider<SuccessViewModel, SuccessState>((ref) {
  return SuccessViewModel();
});

class SuccessViewModel extends StateNotifier<SuccessState> {
  SuccessViewModel() : super(const SuccessState());

  void setMessage(String message) {
    state = state.copyWith(message: message);
  }
}
