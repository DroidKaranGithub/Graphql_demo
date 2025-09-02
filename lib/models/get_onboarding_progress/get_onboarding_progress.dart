import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_onboarding_progress.freezed.dart';
part 'get_onboarding_progress.g.dart';

@freezed
class GetOnboardingProgressResponse with _$GetOnboardingProgressResponse {
  const factory GetOnboardingProgressResponse({
    bool? success,
    String? message,
    Progress? progress,
  }) = _GetOnboardingProgressResponse;

  factory GetOnboardingProgressResponse.fromJson(Map<String, dynamic> json) =>
      _$GetOnboardingProgressResponseFromJson(json);
}

@freezed
class Progress with _$Progress {
  const factory Progress({
    String? influencerId,
    int? currentStep,
    String? status,
    List<int>? completedSteps,
    int? totalSteps,
    int? completionPercentage,
    DateTime? lastCompletedAt,
    List<QuestionnaireAnswer>? questionnaireAnswers,
    List<dynamic>? interviewSessions, // unknown shape
  }) = _Progress;

  factory Progress.fromJson(Map<String, dynamic> json) =>
      _$ProgressFromJson(json);
}

@freezed
class QuestionnaireAnswer with _$QuestionnaireAnswer {
  const factory QuestionnaireAnswer({
    String? id,
    String? influencerId,
    String? questionId,
    String? answer,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuestionnaireAnswer;

  factory QuestionnaireAnswer.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireAnswerFromJson(json);
}
