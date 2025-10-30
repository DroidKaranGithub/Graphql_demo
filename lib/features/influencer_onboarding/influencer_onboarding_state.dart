import 'dart:io';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/get_onboarding_step_data.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:video_player/video_player.dart';

class CreatorsOnboardingState {
  const CreatorsOnboardingState({
    this.photoId,
    this.selfieWithId,
    this.progress = 0.0,
    this.mainStepIndex = 0,
    this.subStepIndex = 0,
    this.isRecording = false,
    this.isRecordingStop = false,
    this.videoFile,
    this.videoPlayerController,
    this.chatMessages = const [],
    this.completedSteps = const [],
    this.isLoading = false,
    this.isVideoInitialized = false,
    this.isPlaying = false,
    this.isFileSelectClick = false,
    this.isConsentLoading = false,
    this.isSocialMediaLinkLoading = false,
    this.videos = const [],
    this.consentId,
    this.consentText,
    this.consentMessage,
    this.isProgressApiLoading = false,
    this.photoIdStep1,
    this.loginUserData,
    this.onboardingStepData,
    this.step2ProfileImageFile,
    this.step2ProfileImagePath,
  });

  final File? photoId;
  final File? selfieWithId;
  final double progress;
  final int mainStepIndex;
  final int subStepIndex;
  final bool isRecording;
  final bool isRecordingStop;
  final File? videoFile;
  final VideoPlayerController? videoPlayerController;
  final List<ChatMessage> chatMessages;
  final List<int> completedSteps;
  final bool isLoading;
  final bool isVideoInitialized;
  final bool isPlaying;
  final bool isFileSelectClick;
  final bool isConsentLoading;
  final bool isSocialMediaLinkLoading;
  final List<SelectedVideo> videos;
  final String? consentId;
  final String? consentText;
  final String? consentMessage;
  final bool isProgressApiLoading;
  final File? photoIdStep1;
  final Query$Me$me? loginUserData;
  final Query$GetOnboardingStepData? onboardingStepData;
  final File? step2ProfileImageFile;
  final String? step2ProfileImagePath;

  CreatorsOnboardingState copyWith({
    File? photoId,
    File? selfieWithId,
    bool clearPhotoId = false,
    bool clearSelfieWithId = false,
    bool clearPhotoIdStep1 = false,
    double? progress,
    int? mainStepIndex,
    int? subStepIndex,
    bool? isRecording,
    bool? isRecordingStop,
    File? videoFile,
    VideoPlayerController? videoPlayerController,
    List<ChatMessage>? chatMessages,
    List<int>? completedSteps,
    bool? isLoading,
    bool? isVideoInitialized,
    bool? isPlaying,
    bool? isFileSelectClick,
    bool? isConsentLoading,
    bool? isSocialMediaLinkLoading,
    List<SelectedVideo>? videos,
    String? consentId,
    String? consentText,
    String? consentMessage,
    bool? isProgressApiLoading,
    File? photoIdStep1,
    Query$Me$me? loginUserData,
    Query$GetOnboardingStepData? onboardingStepData,
    File? step2ProfileImageFile,
    String? step2ProfileImagePath,
  }) {
    return CreatorsOnboardingState(
      photoId: clearPhotoId ? null : (photoId ?? this.photoId),
      selfieWithId:
          clearSelfieWithId ? null : (selfieWithId ?? this.selfieWithId),
      progress: progress ?? this.progress,
      mainStepIndex: mainStepIndex ?? this.mainStepIndex,
      subStepIndex: subStepIndex ?? this.subStepIndex,
      isRecording: isRecording ?? this.isRecording,
      isRecordingStop: isRecordingStop ?? this.isRecordingStop,
      videoFile: videoFile ?? this.videoFile,
      videoPlayerController:
          videoPlayerController ?? this.videoPlayerController,
      chatMessages: chatMessages ?? this.chatMessages,
      completedSteps: completedSteps ?? this.completedSteps,
      isLoading: isLoading ?? this.isLoading,
      isVideoInitialized: isVideoInitialized ?? this.isVideoInitialized,
      isPlaying: isPlaying ?? this.isPlaying,
      isFileSelectClick: isFileSelectClick ?? this.isFileSelectClick,
      videos: videos ?? this.videos,
      isConsentLoading: isConsentLoading ?? this.isConsentLoading,
      isSocialMediaLinkLoading:
          isSocialMediaLinkLoading ?? this.isSocialMediaLinkLoading,
      consentId: consentId ?? this.consentId,
      consentText: consentText ?? this.consentText,
      consentMessage: consentMessage ?? this.consentMessage,
      isProgressApiLoading: isProgressApiLoading ?? this.isProgressApiLoading,
      photoIdStep1:
          clearPhotoIdStep1 ? null : (photoIdStep1 ?? this.photoIdStep1),
      loginUserData: loginUserData ?? this.loginUserData,
      onboardingStepData: onboardingStepData ?? this.onboardingStepData,
      step2ProfileImageFile:
          step2ProfileImageFile ?? this.step2ProfileImageFile,
      step2ProfileImagePath:
          step2ProfileImagePath ?? this.step2ProfileImagePath,
    );
  }
}
