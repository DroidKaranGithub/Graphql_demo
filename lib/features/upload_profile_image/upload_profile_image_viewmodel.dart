import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

final uploadProfileImageViewModelProvider =
    StateNotifierProvider<UploadProfileImageViewModel, UploadProfileImageState>(
        (ref) {
  return UploadProfileImageViewModel();
});

class UploadProfileImageViewModel
    extends StateNotifier<UploadProfileImageState> {
  UploadProfileImageViewModel() : super(const UploadProfileImageState());

  final ImagePicker _picker = ImagePicker();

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

  Future<void> pickImage(ImageSource source, BuildContext context) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null && context.mounted) {
      final cropper = ImageCropper();
      final croppedFile = await cropper.cropImage(
        sourcePath: pickedFile.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            cropStyle: CropStyle.circle,
          ),
          IOSUiSettings(
            title: 'Crop Image',
            cropStyle: CropStyle.circle,
          ),
        ],
      );

      if (croppedFile != null) {
        setSelectedImagePath(croppedFile.path);
      }
    }
  }
}
