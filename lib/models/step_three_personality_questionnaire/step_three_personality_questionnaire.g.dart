// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step_three_personality_questionnaire.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StepThreePersonalityQuestionnaireImpl
    _$$StepThreePersonalityQuestionnaireImplFromJson(
            Map<String, dynamic> json,) =>
        _$StepThreePersonalityQuestionnaireImpl(
          data: Data.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$StepThreePersonalityQuestionnaireImplToJson(
        _$StepThreePersonalityQuestionnaireImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$DataImpl _$$DataImplFromJson(Map<String, dynamic> json) => _$DataImpl(
      stepThreeUploadPersonalityQuestionnaire:
          StepThreeUploadPersonalityQuestionnaire.fromJson(
              json['stepThreeUploadPersonalityQuestionnaire']
                  as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$DataImplToJson(_$DataImpl instance) =>
    <String, dynamic>{
      'stepThreeUploadPersonalityQuestionnaire':
          instance.stepThreeUploadPersonalityQuestionnaire,
    };

_$StepThreeUploadPersonalityQuestionnaireImpl
    _$$StepThreeUploadPersonalityQuestionnaireImplFromJson(
            Map<String, dynamic> json,) =>
        _$StepThreeUploadPersonalityQuestionnaireImpl(
          success: json['success'] as bool,
          message: json['message'] as String,
          statusCode: (json['statusCode'] as num).toInt(),
        );

Map<String, dynamic> _$$StepThreeUploadPersonalityQuestionnaireImplToJson(
        _$StepThreeUploadPersonalityQuestionnaireImpl instance,) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'statusCode': instance.statusCode,
    };
