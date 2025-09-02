// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_onboarding_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetOnboardingProgressResponseImpl
    _$$GetOnboardingProgressResponseImplFromJson(Map<String, dynamic> json) =>
        _$GetOnboardingProgressResponseImpl(
          success: json['success'] as bool?,
          message: json['message'] as String?,
          progress: json['progress'] == null
              ? null
              : Progress.fromJson(json['progress'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetOnboardingProgressResponseImplToJson(
        _$GetOnboardingProgressResponseImpl instance,) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'progress': instance.progress,
    };

_$ProgressImpl _$$ProgressImplFromJson(Map<String, dynamic> json) =>
    _$ProgressImpl(
      influencerId: json['influencerId'] as String?,
      currentStep: (json['currentStep'] as num?)?.toInt(),
      status: json['status'] as String?,
      completedSteps: (json['completedSteps'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      totalSteps: (json['totalSteps'] as num?)?.toInt(),
      completionPercentage: (json['completionPercentage'] as num?)?.toInt(),
      lastCompletedAt: json['lastCompletedAt'] == null
          ? null
          : DateTime.parse(json['lastCompletedAt'] as String),
      questionnaireAnswers: (json['questionnaireAnswers'] as List<dynamic>?)
          ?.map((e) => QuestionnaireAnswer.fromJson(e as Map<String, dynamic>))
          .toList(),
      interviewSessions: json['interviewSessions'] as List<dynamic>?,
    );

Map<String, dynamic> _$$ProgressImplToJson(_$ProgressImpl instance) =>
    <String, dynamic>{
      'influencerId': instance.influencerId,
      'currentStep': instance.currentStep,
      'status': instance.status,
      'completedSteps': instance.completedSteps,
      'totalSteps': instance.totalSteps,
      'completionPercentage': instance.completionPercentage,
      'lastCompletedAt': instance.lastCompletedAt?.toIso8601String(),
      'questionnaireAnswers': instance.questionnaireAnswers,
      'interviewSessions': instance.interviewSessions,
    };

_$QuestionnaireAnswerImpl _$$QuestionnaireAnswerImplFromJson(
        Map<String, dynamic> json,) =>
    _$QuestionnaireAnswerImpl(
      id: json['id'] as String?,
      influencerId: json['influencerId'] as String?,
      questionId: json['questionId'] as String?,
      answer: json['answer'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$QuestionnaireAnswerImplToJson(
        _$QuestionnaireAnswerImpl instance,) =>
    <String, dynamic>{
      'id': instance.id,
      'influencerId': instance.influencerId,
      'questionId': instance.questionId,
      'answer': instance.answer,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
