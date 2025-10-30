import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:camera/camera.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/create_consent.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/create_influencer_subscription_plan.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_four_upload_introductory_interview.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_three_upload_personality_questionnaire.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_two_upload_avatar_videos.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_state.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_avatar_connex/services/graphql_avatar_service.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/secure_file_handler.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:tiktok_sdk_login_share/tiktok_sdk_login_share.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart' as vt;

class CreatorsOnboardingViewmodel
    extends StateNotifier<CreatorsOnboardingState> {
  CreatorsOnboardingViewmodel(
    this._graphQLService,
    this._secureTokenStorage,
    this._graphQLFinanceService,
    this._graphQLAvatarService,
  ) : super(const CreatorsOnboardingState()) {
    _init();
  }
  final GraphQlFinanceService _graphQLFinanceService;
  final GraphQlAvatarService _graphQLAvatarService;
  final SecureTokenStorageService _secureTokenStorage;
  final ImagePicker picker = ImagePicker();
  // 🧠 Controllers & FocusNodes for each TextField
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final controller3 = TextEditingController();
  final controller4 = TextEditingController();
  final controller5 = TextEditingController();
  final chatController = TextEditingController();
  final subscriberController = TextEditingController();

  final focusNode1 = FocusNode();
  final focusNode2 = FocusNode();
  final focusNode3 = FocusNode();
  final focusNode4 = FocusNode();
  final focusNode5 = FocusNode();
  final subscriberFocusNode = FocusNode();

  final displayNameController = TextEditingController();
  final descriptionController = TextEditingController();

  final displayNameFocusNode = FocusNode();
  final descriptionFocusNode = FocusNode();

  final GraphQLService _graphQLService;

  // No need for additional methods, directly check if text is empty in the UI

  final scrollController = ScrollController();

  CameraController? controller;
  bool isCameraInitialized = false;
  late VideoPlayerController videoPlayerController;
  Future<void> _init() async {
    await initVideoPlayer();
    final loginUserData = await _secureTokenStorage.getUserData();
    state = state.copyWith(loginUserData: loginUserData);
    await fetchOnboardingStepData();
  }

  @override
  void dispose() {
    controller1.dispose();
    controller2.dispose();
    controller3.dispose();
    controller4.dispose();
    controller5.dispose();
    chatController.dispose();
    subscriberController.dispose();
    displayNameController.dispose();
    descriptionController.dispose();
    scrollController.dispose();
    focusNode1.dispose();
    focusNode2.dispose();
    focusNode3.dispose();
    focusNode4.dispose();
    focusNode5.dispose();
    subscriberFocusNode.dispose();
    displayNameFocusNode.dispose();
    descriptionFocusNode.dispose();
    super.dispose();
  }

  void selectFileClick() {
    state = state.copyWith(isFileSelectClick: !state.isFileSelectClick);
  }

  // Step 1
  Future<void> initVideoPlayer() async {
    videoPlayerController =
        VideoPlayerController.asset(ImageConst.videoCallDemo);
    await videoPlayerController.initialize();
    await videoPlayerController.setLooping(true);

    state = state.copyWith(isVideoInitialized: true);
  }

  Future<void> startVideo() async {
    if (videoPlayerController.value.isPlaying) {
      await videoPlayerController.pause();
    } else {
      await videoPlayerController.play();
    }
    state = state.copyWith(isPlaying: videoPlayerController.value.isPlaying);
  }

  Future<void> stopVideo() async {
    await videoPlayerController.pause();
    state = state.copyWith(isPlaying: videoPlayerController.value.isPlaying);
  }

  Future<void> pickPhotoId(BuildContext context) async {
    try {
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;

      final ext = p.extension(picked.path).toLowerCase();
      debugPrint('Picked file: ${picked.path}');
      debugPrint('File extension: $ext');
      const allowed = {'.jpg', '.jpeg', '.png'};

      if (!allowed.contains(ext)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text(
                'Unsupported file type. Please select a .jpg or .png image.',
              ),
            ),
          );
        }
        return;
      }

      //  Read file into memory
      final bytes = await File(picked.path).readAsBytes();
      try {
        await decodeImage(bytes);
      } catch (_) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text('Selected file is not a valid image.'),
            ),
          );
        }
        return;
      }

      _setStep2Image(File(picked.path));
      state = state.copyWith(progress: 0.5);
    } catch (e) {
      AppLogger.error('pickImageFromGallery error', 'IMAGE', e);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text('Failed to pick image: $e'),
          ),
        );
      }
    }
  }

  void _setStep2Image(File f) {
    state = state.copyWith(
      step2ProfileImageFile: f,
      step2ProfileImagePath: f.path,
    );
  }

  Future<ui.Image> decodeImage(List<int> bytes) {
    final completer = Completer<ui.Image>();
    ui.decodeImageFromList(
      bytes as Uint8List,
      completer.complete,
    );
    return completer.future;
  }

  Future<void> pickSelfieWithId() async {
    final selfieWithIdfile = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (selfieWithIdfile != null) {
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

  Future<File?> compressVideo(File file) async {
    final info = await VideoCompress.compressVideo(
      file.path,
      quality: VideoQuality.MediumQuality,
    );
    return info?.file;
  }

  Future<Map<String, dynamic>> uploadVideo({required String userId}) async {
    state = state.copyWith(isLoading: true);
    try {
      if (state.videoFile == null) throw Exception('No video file to upload');

      final originalVideo = state.videoFile!;

      // ---- VIDEO COMPRESSION ----
      AppLogger.info('Compressing video...');
      final compressedVideo = await compressVideo(originalVideo);
      if (compressedVideo == null) {
        throw Exception('Video compression failed.');
      }

      // Check compressed file size
      final fileSizeMB = compressedVideo.lengthSync() / (1024 * 1024);
      AppLogger.info(
        'Compressed video size: ${fileSizeMB.toStringAsFixed(2)} MB',
      );

      if (fileSizeMB > 8) {
        throw Exception(
          '''
Compressed video is still too large (${fileSizeMB.toStringAsFixed(2)} MB). Please choose a shorter video.''',
        );
      }

      final response = await _graphQLService.uploadConsentVideo(
        userId,
        compressedVideo.path,
      );
      if (response?.stepOneUploadConsentVideo.success ?? false) {
        throw Exception(
            'Video upload: ${response?.stepOneUploadConsentVideo.message}',);
      } else {
        await stopPalying();
        nextSubStep(2);
        AppLogger.debug('Video uploaded successfully', 'VIDEO');
      }
      return response! as Map<String, dynamic>;
    } catch (e) {
      // Error handling code (as you wrote)
      final errorMessage = e.toString();
      AppLogger.error(errorMessage, 'VIDEO', e);
      return {'error': errorMessage};
    } finally {
      nextSubStep(2);
      state = state.copyWith(
        isRecording: false,
        isRecordingStop: false,
        isLoading: false,
      );
      await VideoCompress.cancelCompression();
    }
  }

  Future<Map<String, dynamic>> uploadPhotoIds(
    String influencerId,
    File govtIdFile,
    File selfieWithGovtIdFile,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _graphQLService.uploadPhotoIds(
        influencerId,
        govtIdFile.path,
        selfieWithGovtIdFile.path,
      );

      if (response?.stepOneUploadPhotoIds.success ?? false) {
        throw Exception(
          'Photo ID upload: ${response?.stepOneUploadPhotoIds.message}',
        );
      } else {
        AppLogger.debug('Photo IDs uploaded successfully', 'PHOTO_IDS');
      }
      markStepAsCompleted(1);
      goToMainStep(0);
      previousSubStep(0);
      return response! as Map<String, dynamic>;
    } catch (e) {
      final errorMessage = e.toString();
      AppLogger.error(errorMessage, 'PHOTO_IDS', e);
      return {'error': errorMessage};
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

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
    subscriberFocusNode.dispose();
    displayNameFocusNode.dispose();
    descriptionFocusNode.dispose();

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

  void resetStepThree() {
    controller1.clear();
    controller2.clear();
    controller3.clear();
    controller4.clear();
    controller5.clear();
  }

  Future<Mutation$StepThreeUploadPersonalityQuestionnaire?>
      submitPersonalityQuestionnaireStep3() async {
    final answers = <String>[
      controller1.text.trim(),
      controller2.text.trim(),
      controller3.text.trim(),
      controller4.text.trim(),
      controller5.text.trim(),
    ];

    final firstEmpty = answers.indexWhere((e) => e.isEmpty);
    if (firstEmpty != -1) {
      throw Exception('Please answer all questions before continuing.');
    }
    state = state.copyWith(isLoading: true);
    try {
      AppLogger.info('Submitting Step 3 questionnaire…', 'STEP3');

      final result = await _graphQLService.uploadPersonalityQuestionnaire(
        answers: answers,
      );
      if (result?.stepThreeUploadPersonalityQuestionnaire.success ?? false) {
        throw Exception(
          'step3: ${result?.stepThreeUploadPersonalityQuestionnaire.message}',
        );
      } else {
        AppLogger.debug('step3 questions completed successfully', 'STEP3');
      }
      markStepAsCompleted(3);
      goToMainStep(0);
      previousSubStep(0);
      return result;
    } catch (e) {
      final errorMessage = e.toString();
      AppLogger.error(errorMessage, '', e);
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return null;
  }

  Future<void> submitStepTwoAndGoNext(File displayImage) async {
    state = state.copyWith(isLoading: true);

    try {
      final res = await _graphQLService.stepTwoUpdateInfluencerProfile(
        displayNameController.text.trim(),
        descriptionController.text.trim(),
        displayImage.path,
      );

      if (res!.stepTwoUpdateInfluencerProfile.success) {
        nextSubStep(2);
        // throw Exception(res.stepTwoUpdateInfluencerProfile.message);
      } else {
        AppLogger.debug('step2Updated successfully', 'step2');
      }
    } catch (e) {
      final errorMessage = e.toString();
      AppLogger.error(errorMessage, 'PHOTO_IDS', e);
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void resetStepTwo() {
    displayNameController.clear();
    descriptionController.clear();

    state = state.copyWith(
      clearPhotoId: true,
      isFileSelectClick: false,
    );
  }

  Future<void> pickVideos() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.video,
        allowMultiple: true,
      );

      if (result == null) {
        return;
      }

      final picked = <SelectedVideo>[];
      for (final f in result.files) {
        Uint8List? thumb;
        if (f.path != null) {
          try {
            thumb = await vt.VideoThumbnail.thumbnailData(
              video: f.path!,
              imageFormat: vt.ImageFormat.JPEG,
              maxHeight: 160,
              quality: 60,
            );
          } catch (e) {
            AppLogger.debug('Thumb gen failed: $e', 'VIDEO');
          }
        }
        picked.add(SelectedVideo(file: f, thumb: thumb));
      }

      state = state.copyWith(
        isFileSelectClick: true,
        videos: [...state.videos, ...picked],
      );
    } catch (e) {
      AppLogger.error('pickVideos error', 'VIDEO', e);
    }
  }

  static const int _kMaxBytes = 10 * 1000 * 1000;

  Future<Mutation$StepTwoUploadAvatarVideos?> uploadStepTwoVideos() async {
    final selected = state.videos.where((v) => v.file.path != null).toList();
    if (selected.isEmpty) throw Exception('Please select at least one video.');

    state = state.copyWith(isLoading: true);
    try {
      final files = <File>[];
      for (final v in selected) {
        final f = File(v.file.path!);
        if (!f.existsSync()) {
          continue;
        }

        final ready = await _compressToUnderLimit(f);

        final bytes = await ready.length();
        if (bytes >= _kMaxBytes) {
          throw Exception(
              '“${v.file.name}” is $bytes bytes and exceeds the 100 MB limit. '
              'Please choose a smaller video.');
        }
        files.add(ready);
      }

      if (files.isEmpty) throw Exception('No valid files to upload.');
      final resp =
          await _graphQLService.stepTwoUploadAvatarVideos(filePaths: files);

      state = state.copyWith(
        isLoading: false,
        isFileSelectClick: false,
        videos: const [],
      );
      nextSubStep(4);

      return resp;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    } finally {}
  }

  Future<File> _compressToUnderLimit(File file) async {
    if (await file.length() < _kMaxBytes) return file;

    const ladder = <VideoQuality>[
      VideoQuality.Res640x480Quality,
      VideoQuality.LowQuality,
      VideoQuality.MediumQuality,
    ];

    var current = file;
    for (final q in ladder) {
      final info = await VideoCompress.compressVideo(
        current.path,
        quality: q,
      );
      if (info == null || info.file == null) continue;

      final out = info.file!;
      final len = await out.length();
      AppLogger.debug('Compressed with $q → $len bytes', 'VIDEO');

      if (len < _kMaxBytes) {
        return out;
      }
      if (len < await current.length()) {
        current = out;
      }
    }

    return current;
  }

  void removePickedVideoAt(int index) {
    final list = [...state.videos];
    if (index < 0 || index >= list.length) return;
    list.removeAt(index);
    state = state.copyWith(
      videos: list,
      isFileSelectClick: list.isNotEmpty,
    );
  }

  void clearPickedVideos() {
    state = state.copyWith(videos: const [], isFileSelectClick: false);
  }

  Future<Mutation$CreateInfluencerSubscriptionPlan>
      createSubscriptionPlan() async {
    final rawText = subscriberController.text.trim();

    state = state.copyWith(isLoading: true);
    try {
      final result =
          await _graphQLFinanceService.createInfluencerSubscriptionPlanRaw(
        rawText as int,
      );

      final success = result!.createInfluencerSubscriptionPlan.success == true;
      if (!success) {
        throw Exception(
          result.createInfluencerSubscriptionPlan.message,
        );
      }
      markStepAsCompleted(2);
      goToMainStep(0);
      previousSubStep(0);

      return result;
    } catch (e) {
      AppLogger.error('createSubscriptionPlan error', 'SUB_PLAN', e);
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<List<int>> fetchOnboardingProgress(
    BuildContext context, {
    required String userId,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final resp = await _graphQLService.getOnboardingProgress(userId: userId);
      AppLogger.info('fetchOnboardingProgress response -> $resp', 'ONBOARD');
      if (resp!.getOnboardingProgress.success != true) {
        if (context.mounted) {
          if (resp.getOnboardingProgress.message
              .contains('Influencer not found')) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                behavior: SnackBarBehavior.floating,
                duration: Duration(seconds: 3),
                content: Text(
                  'Influencer not found for this user ID',
                ),
              ),
            );
          }
        }
        throw Exception(resp.getOnboardingProgress.message);
      }
      final prog = resp.getOnboardingProgress.progress ??
          (throw Exception('Missing progress payload.'));

      final completed = prog.completedSteps;
      final pct = prog.completionPercentage.clamp(0, 100) / 100.0;

      state = state.copyWith(
        completedSteps: completed,
        progress: pct,
        isLoading: false,
      );

      AppLogger.info(
        'Progress loaded: steps=${completed.join(", ")} '
            'pct=${(pct * 100).toStringAsFixed(0)}%',
        'ONBOARD',
      );
      state = state.copyWith(isLoading: false);
      return completed;
    } catch (e) {
      AppLogger.error('fetchOnboardingProgress error ->', 'ONBOARD', e);
      state = state.copyWith(isLoading: false);
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<Mutation$StepFourUploadIntroductoryInterview>
      submitIntroductoryInterviewStep4({
    required String chatId,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      AppLogger.info('Submitting Step 4 (chatId=$chatId)…', 'STEP4');

      final result = await _graphQLService.stepFourUploadIntroductoryInterview(
        chatId,
      );

      final success =
          result!.stepFourUploadIntroductoryInterview.success == true;
      final message = result.stepFourUploadIntroductoryInterview.message;

      if (!success) {
        throw Exception(message.isEmpty ? 'Step 4 failed' : message);
      }

      markStepAsCompleted(4);

      AppLogger.info('Step 4 submitted successfully: $message', 'STEP4');
      return result;
    } catch (e) {
      AppLogger.error('submitIntroductoryInterviewStep4 error', 'STEP4', e);
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<Mutation$CreateConsent?> createConsent() async {
    if (state.isConsentLoading) {
      return Future.error('Already loading consent');
    }
    state = state.copyWith(isConsentLoading: true);
    try {
      final result = await _graphQLAvatarService.createConsent();
      if (result != null) {
        state = state.copyWith(
          consentId: result.createConsent?.consentId,
          consentText: result.createConsent?.consentText,
          consentMessage: result.createConsent?.message,
        );
      }

      return result;
    } catch (e, st) {
      AppLogger.error('createConsent failed: $e', 'CONSENT', st);
      rethrow;
    } finally {
      state = state.copyWith(isConsentLoading: false);
    }
  }

  // Facebook Connection
  Future<void> connectFacebook() async {
    try {
      final result = await FacebookAuth.instance
          .login(permissions: ['email', 'public_profile']);
      if (result.status == LoginStatus.success) {
        final accessToken = result.accessToken!;
        AppLogger.debug('Facebook access token: ${accessToken.tokenString}');
        final userData = await FacebookAuth.instance.getUserData();
        final profileLink = userData['link'] as String?;
        AppLogger.debug('Facebook access Profile Url: ${userData['link']}');
        if (profileLink != null && profileLink.isNotEmpty) {
          // await socialMediaLinkConnectApi(
          //   'facebook',
          //   profileLink,
          // );
        }
      } else {
        throw Exception('Facebook login failed: ${result.message}');
      }
    } catch (e) {
      throw Exception('Error during Facebook login: $e');
    }
  }

  Future<void> connectInstagram() async {
    const clientId = '1146984964030521';
    const clientSecret = '488fbc60a7bafb60f67e54537b44ccdb';
    const redirectUri =
        'https://socialsizzle.herokuapp.com/auth/'; // Must match what you set in the Instagram Developer Dashboard

    final dio = Dio();

    // final authUrl = 'https://api.instagram.com/oauth/authorize'
    //     '?client_id=$clientId'
    //     '&redirect_uri=$redirectUri'
    //     '&scope=user_profile'
    //     '&response_type=code';

    const authUrl = '''
https://www.instagram.com/oauth/authorize?force_reauth=true&client_id=1146984964030521&redirect_uri=https://localhost:3000/api/oauth/instagram/callback&response_type=code&scope=instagram_business_basic%2Cinstagram_business_manage_messages%2Cinstagram_business_manage_comments%2Cinstagram_business_content_publish%2Cinstagram_business_manage_insights''';

    try {
      // 1️⃣ Open Instagram OAuth screen
      final result = await FlutterWebAuth2.authenticate(
        url: authUrl,
        callbackUrlScheme: 'myapp',
      );

      // 2️⃣ Extract authorization code
      final code = Uri.parse(result).queryParameters['code'];
      if (code == null) {
        throw Exception('No authorization code received from Instagram');
      }

      AppLogger.debug('Instagram Auth Code: $code', 'Instagram');

      // 3️⃣ Exchange authorization code for access token
      final tokenResponse = await dio.post<Map<String, dynamic>>(
        'https://api.instagram.com/oauth/access_token',
        data: {
          'client_id': clientId,
          'client_secret': clientSecret,
          'grant_type': 'authorization_code',
          'redirect_uri': redirectUri,
          'code': code,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
        ),
      );

      final tokenData = tokenResponse.data;
      final accessToken = tokenData?['access_token'];
      final userId = tokenData?['user_id'];

      if (accessToken == null || userId == null) {
        throw Exception('Failed to retrieve access token or user ID');
      }

      AppLogger.debug('Instagram Access Token: $accessToken', 'Instagram');
      AppLogger.debug('Instagram User ID: $userId', 'Instagram');

      // 4️⃣ Fetch user info using Graph API
      final userResponse = await dio.get<Map<String, dynamic>>(
        'https://graph.instagram.com/$userId',
        queryParameters: {
          'fields': 'id,username',
          'access_token': accessToken,
        },
      );

      final user = userResponse.data;
      final username = user?['username'];
      final profileUrl = 'https://instagram.com/$username';

      AppLogger.debug('Instagram Username: $username', 'Instagram');
      AppLogger.debug('Instagram Profile URL: $profileUrl', 'Instagram');

      // 5️⃣ Link to your backend (like you did with Facebook)
      // await socialMediaLinkConnectApi('instagram', profileUrl);

      AppLogger.info('✅ Instagram linked successfully');
    } catch (e, st) {
      AppLogger.error('Instagram login failed. $e', 'Instagram $st');
    }
  }

  // Future<Map<String, dynamic>> socialMediaLinkConnectApi(
  //   String platform,
  //   String linkOrHandler,
  // ) async {
  //   state = state.copyWith(isSocialMediaLinkLoading: true);
  //   try {
  //     final result = await _graphQLService.stepFiveAddSocialMediaLinksApiCall(
  //       platform,
  //       linkOrHandler,
  //     );

  //     return result;
  //   } catch (e, st) {
  //     AppLogger.error(
  //       'createConsent failed: $e',
  //       'socialMediaLinkConnectApi',
  //       st,
  //     );
  //     rethrow;
  //   } finally {
  //     state = state.copyWith(isSocialMediaLinkLoading: false);
  //   }
  // }

  // TikTok Connection
  Future<void> connectTikTok() async {
    try {
      final result = await TikTokSDK.instance.login(
        permissions: {
          TikTokPermissionType.userInfoBasic,
          TikTokPermissionType.videoList,
        },
        redirectUri:
            'https://webhook.site/7f435ea7-9730-4496-8564-1e409fcce356',
      );
      if (result.status == TikTokLoginStatus.success) {
        AppLogger.debug('Tiktok Details: $result');
      } else {
        throw Exception('TikTok login failed: $result');
      }
    } catch (e) {
      throw Exception('Error during TikTok login: $e');
    }
  }

  Future<void> pickPhotoIdStep1(BuildContext context) async {
    try {
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;

      final ext = p.extension(picked.path).toLowerCase();
      debugPrint('Picked file: ${picked.path}');
      debugPrint('File extension: $ext');
      const allowed = {'.jpg', '.jpeg', '.png'};

      if (!allowed.contains(ext)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text(
                'Unsupported file type. Please select a .jpg or .png image.',
              ),
            ),
          );
        }
        return;
      }

      //  Read file into memory
      final bytes = await File(picked.path).readAsBytes();
      try {
        // If the file really is a PNG/JPG/etc., this succeeds.
        // If the file is corrupted or not really an image, it throws.
        await decodeImage(bytes);
      } catch (_) {
        // If decoding fails, it means the user picked something that looks
        // like an image file but isn’t valid.
        // In that case, a SnackBar is shown to warn the user.
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text('Selected file is not a valid image.'),
            ),
          );
        }
        return;
      }

      state = state.copyWith(
        photoIdStep1: File(picked.path),
        progress: 0.5,
      );
    } catch (e) {
      AppLogger.error('pickImageFromGallery error', 'IMAGE', e);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text('Failed to pick image: $e'),
          ),
        );
      }
    }
  }

  Future<void> fetchOnboardingStepData() async {
    state = state.copyWith(isLoading: true);
    try {
      final data = await _graphQLService.fetchOnboardingStepData();

      // Rebuild the completed steps set for this payload
      final completedSet = <int>{...state.completedSteps};
      if (data != null) {
        if ((data.getOnboardingStepData?.STEP1?.govtId?.isNotEmpty ?? false) ||
            (data.getOnboardingStepData?.STEP2?.bio?.isNotEmpty ?? false) ||
            (data.getOnboardingStepData?.STEP2?.profileImageUrl?.isNotEmpty ??
                false) ||
            (data.getOnboardingStepData?.STEP2?.avatarVideoUrls?.isNotEmpty ??
                false)) {
          // Prefill UI fields when available
          if (displayNameController.text.isEmpty &&
              (data.getOnboardingStepData?.STEP2?.displayName?.isNotEmpty ??
                  false)) {
            displayNameController.text =
                data.getOnboardingStepData?.STEP2?.displayName ?? '';
          }
          if (descriptionController.text.isEmpty &&
              (data.getOnboardingStepData?.STEP2?.bio?.isNotEmpty ?? false)) {
            descriptionController.text =
                data.getOnboardingStepData?.STEP2?.bio ?? '';
          }
        }
        if (data.getOnboardingStepData?.STEP3?.answers?.isNotEmpty ?? false) {
          completedSet.add(3);
        }
        if (data.getOnboardingStepData?.STEP4?.chatId?.isNotEmpty ?? false) {
          completedSet.add(4);
        }
        if (data.getOnboardingStepData?.STEP5?.socialMediaLinks?.isNotEmpty ??
            false) {
          completedSet.add(5);
        }

        // Write state first so the UI has the server data
        state = state.copyWith(
          onboardingStepData: data,
          completedSteps: (completedSet.toList()..sort()),
          isLoading: false,
        );
      }

      // Then hydrate any URLs -> local files so your fields get paths
      // await _hydrateStep1LocalFiles();
      // await _hydrateStep2LocalFiles();
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    }
  }

  void updateCompletedSteps(List<int> completed) {
    state = state.copyWith(completedSteps: completed);
  }
}

final creatorsOnboardingViewmodelProvider =
    StateNotifierProvider<CreatorsOnboardingViewmodel, CreatorsOnboardingState>(
        (ref) {
  final graphQLService = ref.read(graphqlServiceProvider);
  final secureTokenStorage = ref.read(secureTokenStorageServiceProvider);
  final graphQLFinanceService = ref.read(graphqlFinanceServiceProvider);
  final graphQLAvatarService = ref.read(graphqlAvatarServiceProvider);
  final vm = CreatorsOnboardingViewmodel(
    graphQLService,
    secureTokenStorage,
    graphQLFinanceService,
    graphQLAvatarService,
  );
  ref.onDispose(vm.disposeFields);
  return vm;
});

class SelectedVideo {
  SelectedVideo({required this.file, this.thumb});
  final PlatformFile file;
  final Uint8List? thumb;
}
