import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final uploadProfileImageViewModelProvider =
    StateNotifierProvider<UploadProfileImageViewModel, UploadProfileImageState>(
        (ref) {
  return UploadProfileImageViewModel();
});

class UploadProfileImageViewModel
    extends StateNotifier<UploadProfileImageState> {
  UploadProfileImageViewModel() : super(const UploadProfileImageState());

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
