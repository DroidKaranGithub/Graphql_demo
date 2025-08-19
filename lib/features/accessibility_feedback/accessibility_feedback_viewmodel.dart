import 'package:flutter_avatar_connex/features/accessibility_feedback/accessibility_feedback_state.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final accessibilityFeedbackViewModelProvider = StateNotifierProvider<
        AccessibilityFeedbackViewModel, AccessibilityFeedbackState>(
    (ref) => AccessibilityFeedbackViewModel(ref.read(graphqlServiceProvider)),);

class AccessibilityFeedbackViewModel
    extends StateNotifier<AccessibilityFeedbackState> {
  AccessibilityFeedbackViewModel(this._graphqlService)
      : super(const AccessibilityFeedbackState());

  final GraphQLService _graphqlService;

  void updateIssueType(String type) {
    state = state.copyWith(issueType: type);
    _clearValidationError('issueType');
  }

  void updateDescription(String description) {
    state = state.copyWith(description: description);
    _clearValidationError('description');
  }

  void updateAssistiveTechnology(String technology) {
    state = state.copyWith(assistiveTechnology: technology);
  }

  void updateSeverity(String severity) {
    state = state.copyWith(severity: severity);
  }

  void updateDeviceInfo(String deviceInfo) {
    state = state.copyWith(deviceInfo: deviceInfo);
    _clearValidationError('deviceInfo');
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
    _clearValidationError('email');
  }

  void _clearValidationError(String field) {
    final updatedErrors = Map<String, String>.from(state.validationErrors)
    ..remove(field);
    state = state.copyWith(validationErrors: updatedErrors);
  }

  bool _validateForm() {
    final errors = <String, String>{};

    if (state.issueType.isEmpty) {
      errors['issueType'] = 'Please select an issue type';
    }

    if (state.description.trim().isEmpty) {
      errors['description'] = 'Please describe the accessibility issue';
    }

    if (state.deviceInfo.trim().isEmpty) {
      errors['deviceInfo'] = 'Please provide device and browser information';
    }

    if (state.email.isNotEmpty && !_isValidEmail(state.email)) {
      errors['email'] = 'Please enter a valid email address';
    }

    state = state.copyWith(validationErrors: errors);
    return errors.isEmpty;
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  Future<void> submitFeedback() async {
    if (!_validateForm()) return;

    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    );

    try {
      final result = await _graphqlService.submitAccessibilityFeedback(
        issueType: state.issueType,
        description: state.description,
        assistiveTechnology: state.assistiveTechnology.isNotEmpty
            ? state.assistiveTechnology
            : null,
        severity: state.severity,
        deviceInfo: state.deviceInfo,
        email: state.email.isNotEmpty ? state.email : null,
      );

      final ticketId = result['ticketId'] ?? 'N/A';
      state = state.copyWith(
        isLoading: false,
        successMessage: '''
Your accessibility feedback has been submitted successfully! '''
            'Reference ID: $ticketId. Thank you for helping us improve!',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to submit feedback. Please try again.',
      );
    }
  }

  void clearMessages() {
    state = state.copyWith(
      successMessage: null,
      errorMessage: null,
    );
  }

  void resetForm() {
    state = const AccessibilityFeedbackState();
  }
}
