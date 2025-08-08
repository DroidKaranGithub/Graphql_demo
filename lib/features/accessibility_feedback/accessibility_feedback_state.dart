import 'package:freezed_annotation/freezed_annotation.dart';

part 'accessibility_feedback_state.freezed.dart';

@freezed
abstract class AccessibilityFeedbackState with _$AccessibilityFeedbackState {
  const factory AccessibilityFeedbackState({
    @Default(false) bool isLoading,
    @Default('') String issueType,
    @Default('') String description,
    @Default('') String assistiveTechnology,
    @Default('Medium') String severity,
    @Default('') String deviceInfo,
    @Default('') String email,
    @Default({}) Map<String, String> validationErrors,
    String? successMessage,
    String? errorMessage,
  }) = _AccessibilityFeedbackState;
}
