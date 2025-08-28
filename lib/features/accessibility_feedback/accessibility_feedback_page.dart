import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/accessibility_feedback/accessibility_feedback_viewmodel.dart';
import 'package:flutter_avatar_connex/features/accessibility_feedback/widgets/feedback_form_field.dart';
import 'package:flutter_avatar_connex/features/accessibility_feedback/widgets/issue_type_dropdown.dart';
import 'package:flutter_avatar_connex/features/accessibility_feedback/widgets/severity_dropdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AccessibilityFeedbackPage extends ConsumerStatefulWidget {
  const AccessibilityFeedbackPage({super.key});

  @override
  ConsumerState<AccessibilityFeedbackPage> createState() =>
      _AccessibilityFeedbackPageState();
}

class _AccessibilityFeedbackPageState
    extends ConsumerState<AccessibilityFeedbackPage> {
  @override
  void initState() {
    super.initState();
    // Auto-populate device information
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(accessibilityFeedbackViewModelProvider.notifier)
          .updateDeviceInfo('Auto-detected: Flutter Mobile App');
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(accessibilityFeedbackViewModelProvider);
    final viewModel = ref.read(accessibilityFeedbackViewModelProvider.notifier);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A0118),
            Color(0xFF2A0E60),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => context.pop(),
          ),
          title: const Text(
            'Report Accessibility Issue',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Issue Type Dropdown
              IssueTypeDropdown(
                value: state.issueType,
                onChanged: (value) => viewModel.updateIssueType(value ?? ''),
                errorText: state.validationErrors['issueType'],
              ),
              const SizedBox(height: 24),

              // Description Field
              FeedbackFormField(
                label: 'Accessibility Issue Description',
                hintText: 'Describe the accessibility issue you encountered...',
                onChanged: viewModel.updateDescription,
                errorText: state.validationErrors['description'],
                isRequired: true,
                maxLines: 4,
              ),
              const SizedBox(height: 24),

              // Assistive Technology Field
              FeedbackFormField(
                label: 'Assistive Technology Used (Optional)',
                hintText: '''
e.g. NVDA, JAWS, VoiceOver, Dragon NaturallySpeaking''',
                onChanged: viewModel.updateAssistiveTechnology,
              ),
              const SizedBox(height: 24),

              // Severity Dropdown
              SeverityDropdown(
                value: state.severity,
                onChanged: (value) => viewModel.updateSeverity(
                  value ?? 'Medium',
                ),
              ),
              const SizedBox(height: 24),

              // Device Info Field
              FeedbackFormField(
                label: 'Device and Browser Information',
                hintText: 'e.g. iPhone 15, Safari; Windows 10, Chrome',
                onChanged: viewModel.updateDeviceInfo,
                errorText: state.validationErrors['deviceInfo'],
                isRequired: true,
                maxLines: 2,
              ),
              const SizedBox(height: 24),

              // Email Field
              FeedbackFormField(
                label: 'Your Email Address (Optional)',
                hintText: 'your.email@example.com',
                onChanged: viewModel.updateEmail,
                errorText: state.validationErrors['email'],
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 8),

              // Anonymous note
              const Text(
                'Leave email blank to submit anonymously',
                style: TextStyle(
                  color: Color(0xFF9CA3AF),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 32),

              // Success/Error Messages
              if (state.successMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    border: Border.all(color: Colors.green),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    state.successMessage!,
                    style: const TextStyle(color: Colors.green),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              if (state.errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    state.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Action Buttons
              Row(
                children: [
                  // Cancel Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: state.isLoading
                          ? null
                          : () {
                              viewModel.resetForm();
                              context.pop();
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B5CF6),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Submit Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: state.isLoading
                          ? null
                          : () async {
                              await viewModel.submitFeedback();
                              if (state.successMessage != null && mounted) {
                                // Auto-dismiss after successful submission
                                Future.delayed(const Duration(seconds: 3), () {
                                  if (context.mounted) {
                                    viewModel.resetForm();
                                    context.pop();
                                  }
                                });
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1F2937),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(color: Color(0xFF3F3F46)),
                        ),
                      ),
                      child: state.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'Submit Report',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Footer
              const Center(
                child: Text(
                  '© 2024 AI Avatar Enterprise, Inc. All Rights Reserved.',
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
