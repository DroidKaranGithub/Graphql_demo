import 'package:freezed_annotation/freezed_annotation.dart';

part 'step_three_personality_questionnaire.freezed.dart';
part 'step_three_personality_questionnaire.g.dart';

@freezed
class StepThreePersonalityQuestionnaire
    with _$StepThreePersonalityQuestionnaire {
  const factory StepThreePersonalityQuestionnaire({
    required Data data,
  }) = _StepThreePersonalityQuestionnaire;

  factory StepThreePersonalityQuestionnaire.fromJson(
          Map<String, dynamic> json,) =>
      _$StepThreePersonalityQuestionnaireFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    required StepThreeUploadPersonalityQuestionnaire
        stepThreeUploadPersonalityQuestionnaire,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
class StepThreeUploadPersonalityQuestionnaire
    with _$StepThreeUploadPersonalityQuestionnaire {
  const factory StepThreeUploadPersonalityQuestionnaire({
    required bool success,
    required String message,
    required int statusCode,
  }) = _StepThreeUploadPersonalityQuestionnaire;

  factory StepThreeUploadPersonalityQuestionnaire.fromJson(
          Map<String, dynamic> json,) =>
      _$StepThreeUploadPersonalityQuestionnaireFromJson(json);
}
