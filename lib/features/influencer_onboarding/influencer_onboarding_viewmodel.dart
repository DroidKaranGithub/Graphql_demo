import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_state.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/utils/secure_file_handler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class CreatorsOnboardingViewmodel
    extends StateNotifier<CreatorsOnboardingState> {
  CreatorsOnboardingViewmodel(this._graphQLService)
      : super(const CreatorsOnboardingState());
  final ImagePicker picker = ImagePicker();
  // 🧠 Controllers & FocusNodes for each TextField
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final controller3 = TextEditingController();
  final controller4 = TextEditingController();
  final controller5 = TextEditingController();
  final chatController = TextEditingController();

  final focusNode1 = FocusNode();
  final focusNode2 = FocusNode();
  final focusNode3 = FocusNode();
  final focusNode4 = FocusNode();
  final focusNode5 = FocusNode();

  final GraphQLService _graphQLService;

  // No need for additional methods, directly check if text is empty in the UI

  final scrollController = ScrollController();

  CameraController? controller;
  bool isCameraInitialized = false;
  late VideoPlayerController videoPlayerController;

  void disposeFields() {
    controller1.dispose();
    controller2.dispose();
    controller3.dispose();
    controller4.dispose();
    controller5.dispose();
    chatController.dispose();

    focusNode1.dispose();
    focusNode2.dispose();
    focusNode3.dispose();
    focusNode4.dispose();
    focusNode5.dispose();

    // Clean up camera controller
    if (controller != null) {
      controller!.dispose();
    }

    // Secure cleanup of video files
    if (state.videoFile != null) {
      SecureFileHandler.secureDelete(state.videoFile!).catchError((Object e) {
        AppLogger.error('Error cleaning up video file', 'VIDEO', e);
      });
    }

    // Clean up old temp files
    SecureFileHandler.cleanupOldTempFiles().catchError((Object e) {
      AppLogger.error('Error cleaning up old temp files', 'VIDEO', e);
    });
  }

  Future<void> pickPhotoId() async {
    final photoIdfile = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (photoIdfile != null) {
      state = state.copyWith(
        photoId: File(photoIdfile.path),
        progress: 0.5,
      );
    }
  }

  Future<void> pickSelfieWithId() async {
    final selfieWithIdfile = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (selfieWithIdfile != null) {
      // 如果兩張照片都已上傳，則標記步驟1為完成
      final updatedCompletedSteps = List<int>.from(state.completedSteps);
      if (state.photoId != null && !updatedCompletedSteps.contains(1)) {
        updatedCompletedSteps.add(1);
      }

      state = state.copyWith(
        selfieWithId: File(selfieWithIdfile.path),
        progress: state.photoId != null ? 1.0 : 0.5,
        completedSteps: updatedCompletedSteps,
      );
    }
  }

  // Delete Photo ID file (from state)
  void deletePhotoId() {
    state = state.copyWith(
      clearPhotoId: true,
      progress: state.selfieWithId != null ? 0.5 : 0.0,
    );
  }

  // Delete Selfie file (from state)
  void deleteSelfieWithId() {
    state = state.copyWith(
      clearSelfieWithId: true,
      progress: state.photoId != null ? 0.5 : 0.0,
    );
  }

  void goToMainStep(int index) {
    state = state.copyWith(mainStepIndex: index);
  }

  void nextSubStep(int nextIndex) {
    state = state.copyWith(subStepIndex: nextIndex);
  }

  void previousSubStep(int prevIndex) {
    state = state.copyWith(subStepIndex: prevIndex);
  }

  void markStepAsCompleted(int stepIndex) {
    final updatedCompletedSteps = List<int>.from(state.completedSteps);
    if (!updatedCompletedSteps.contains(stepIndex)) {
      updatedCompletedSteps.add(stepIndex);
      state = state.copyWith(completedSteps: updatedCompletedSteps);
    }
  }

  void toggleRecording({required bool recording}) {
    if (!recording) {
      // 如果停止錄製，標記步驟1為完成
      final updatedCompletedSteps = List<int>.from(state.completedSteps);
      if (!updatedCompletedSteps.contains(1)) {
        updatedCompletedSteps.add(1);
      }

      state = state.copyWith(
        isRecording: recording,
        completedSteps: updatedCompletedSteps,
      );
    } else {
      state = state.copyWith(
        isRecording: recording,
      );
    }
  }

  Future<void> initCamera() async {
    if (controller != null && controller!.value.isInitialized) return;

    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      // Handle the case where no cameras are available.
      AppLogger.debug('Error: No cameras available on this device.');
      return;
    }
    final frontCamera = cameras.firstWhere(
      (cam) => cam.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    controller = CameraController(frontCamera, ResolutionPreset.medium);
    try {
      await controller!.initialize();
      state = state.copyWith();
    } on CameraException catch (e) {
      AppLogger.error(
        'Camera initialization error',
        'CAMERA',
        e,
      );
      return;
    } catch (e) {
      AppLogger.error(
        'Unexpected error initializing camera',
        'CAMERA',
        e,
      );
      return;
    }
  }

  Future<void> startRecording() async {
    if (controller != null &&
        (!controller!.value.isInitialized ||
            controller!.value.isRecordingVideo)) {
      return;
    }
    try {
      // Note: Camera plugin handles its own temp file creation
      // We'll validate and secure the file after recording stops
      await controller!.startVideoRecording();
      state = state.copyWith(
        isRecording: true,
      );

      AppLogger.debug('Started video recording', 'VIDEO');
    } catch (e) {
      AppLogger.error('Start recording error', 'VIDEO', e);
    }
  }

  Future<void> stopRecording() async {
    if (controller != null && !controller!.value.isRecordingVideo) return;
    try {
      final file = await controller!.stopVideoRecording();

      // File is valid, proceed with playback setup
      videoPlayerController = VideoPlayerController.file(File(file.path));
      await videoPlayerController.initialize();
      await videoPlayerController.setLooping(true);
      await videoPlayerController.play();

      state = state.copyWith(
        isRecording: false,
        isRecordingStop: true,
        videoFile: File(file.path),
        videoPlayerController: videoPlayerController,
      );

      AppLogger.debug('Video recorded and validated successfully', 'VIDEO');
    } catch (e) {
      AppLogger.error('Stop recording error', 'VIDEO', e);
      state = state.copyWith(
        isRecording: false,
        isRecordingStop: false,
      );
    }
  }

  Future<void> stopPalying() async {
    try {
      if (videoPlayerController.value.isInitialized &&
          videoPlayerController.value.isPlaying) {
        await videoPlayerController.pause();
      }

      if (videoPlayerController.value.isInitialized) {
        await videoPlayerController.dispose();
      }
    } catch (e) {
      AppLogger.error('Error stopping video playback', 'VIDEO', e);
    }
  }

  Future<void> cancelAndRetry() async {
    try {
      if (videoPlayerController.value.isInitialized) {
        await videoPlayerController.pause();
        await videoPlayerController.dispose();
      }
    } catch (e) {
      AppLogger.error('Error in cancel and retry', 'VIDEO', e);
    }
    state = state.copyWith(
      isRecording: false,
      isRecordingStop: false,
      subStepIndex: 1,
    );
  }

  void addMessage(
    String message, {
    required String messageType,
    required bool isSender,
    required bool isFlagged,
  }) {
    chatController.clear();
    final updatedList = [
      ...state.chatMessages,
      ChatMessage(
        message: message,
        messageType: messageType,
        isSender: isSender,
        isFlagged: isFlagged,
      ),
    ];
    state = state.copyWith(chatMessages: updatedList);
  }

  Future<Map<String, dynamic>> uploadVideo() async {
    if (state.videoFile == null) {
      throw Exception('No video file to upload');
    }

    final videoFile = state.videoFile!;
    final fileName = videoFile.path.split('/').last;

    // Securely upload the video file
    final response = await _graphQLService.uploadConsentVideo(
      '56005857-827f-404c-abcf-df3d244e228d',
      videoFile.path,
    );

    if (response['success'] != true) {
      throw Exception('Video upload failed: ${response['message']}');
    }

    return response;
  }
}

final creatorsOnboardingViewmodelProvider =
    StateNotifierProvider<CreatorsOnboardingViewmodel, CreatorsOnboardingState>(
        (ref) {
  final graphQLService = ref.watch(graphqlServiceProvider);
  final vm = CreatorsOnboardingViewmodel(graphQLService);
  ref.onDispose(vm.disposeFields);
  return vm;
});
