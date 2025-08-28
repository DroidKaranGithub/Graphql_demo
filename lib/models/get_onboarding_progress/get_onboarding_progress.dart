import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_onboarding_progress.freezed.dart';
part 'get_onboarding_progress.g.dart';

@freezed
class GetOnboardingProgressResponse with _$GetOnboardingProgressResponse {
  const factory GetOnboardingProgressResponse({
    GetOnboardingProgress? getOnboardingProgress,
  }) = _GetOnboardingProgressResponse;

  factory GetOnboardingProgressResponse.fromJson(Map<String, dynamic> json) =>
      _$GetOnboardingProgressResponseFromJson(json);
}

@freezed
class GetOnboardingProgress with _$GetOnboardingProgress {
  const factory GetOnboardingProgress({
    bool? success,
    String? message,
    OnboardingProgress? progress,
  }) = _GetOnboardingProgress;

  factory GetOnboardingProgress.fromJson(Map<String, dynamic> json) =>
      _$GetOnboardingProgressFromJson(json);
}

@freezed
class OnboardingProgress with _$OnboardingProgress {
  const factory OnboardingProgress({
    String? influencerId,
    int? currentStep,
    String? status,
    List<int>? completedSteps,
    int? totalSteps,
    int? completionPercentage,
    DateTime? lastCompletedAt,
  }) = _OnboardingProgress;

  factory OnboardingProgress.fromJson(Map<String, dynamic> json) =>
      _$OnboardingProgressFromJson(json);
}
