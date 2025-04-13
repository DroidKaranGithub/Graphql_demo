import 'package:flutter_avatar_connex/features/profile_complete/profile_complete_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileCompleteViewModelProvider =
    StateNotifierProvider<ProfileCompleteViewModel, ProfileCompleteState>((ref) {
  return ProfileCompleteViewModel();
});

class ProfileCompleteViewModel extends StateNotifier<ProfileCompleteState> {
  ProfileCompleteViewModel() : super(const ProfileCompleteState());

  void goToNextStep() {
    state = state.copyWith(currentStep: state.currentStep + 1);
  }

  void goToPreviousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void setSelectedImagePath(String path) {
    state = state.copyWith(selectedImagePath: path);
  }
}
