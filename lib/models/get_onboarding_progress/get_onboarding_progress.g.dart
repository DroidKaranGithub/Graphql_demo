// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_onboarding_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetOnboardingProgressResponseImpl
    _$$GetOnboardingProgressResponseImplFromJson(Map<String, dynamic> json) =>
        _$GetOnboardingProgressResponseImpl(
          getOnboardingProgress: json['getOnboardingProgress'] == null
              ? null
              : GetOnboardingProgress.fromJson(
                  json['getOnboardingProgress'] as Map<String, dynamic>,),
        );

Map<String, dynamic> _$$GetOnboardingProgressResponseImplToJson(
        _$GetOnboardingProgressResponseImpl instance,) =>
    <String, dynamic>{
      'getOnboardingProgress': instance.getOnboardingProgress,
    };

_$GetOnboardingProgressImpl _$$GetOnboardingProgressImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetOnboardingProgressImpl(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      progress: json['progress'] == null
          ? null
          : OnboardingProgress.fromJson(
              json['progress'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$GetOnboardingProgressImplToJson(
        _$GetOnboardingProgressImpl instance,) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'progress': instance.progress,
    };

_$OnboardingProgressImpl _$$OnboardingProgressImplFromJson(
        Map<String, dynamic> json,) =>
    _$OnboardingProgressImpl(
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
    );

Map<String, dynamic> _$$OnboardingProgressImplToJson(
        _$OnboardingProgressImpl instance,) =>
    <String, dynamic>{
      'influencerId': instance.influencerId,
      'currentStep': instance.currentStep,
      'status': instance.status,
      'completedSteps': instance.completedSteps,
      'totalSteps': instance.totalSteps,
      'completionPercentage': instance.completionPercentage,
      'lastCompletedAt': instance.lastCompletedAt?.toIso8601String(),
    };
