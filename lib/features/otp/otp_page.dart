import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/features/otp/otp_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Custom TextEditingController to handle backspace key
class OtpTextEditingController extends TextEditingController {
  OtpTextEditingController({
    required this.index,
    required this.onBackspace,
    super.text,
  });
  final int index;
  final void Function(int) onBackspace;

  @override
  set value(TextEditingValue newValue) {
    // Detect if it's a delete operation
    if (text.isNotEmpty && newValue.text.isEmpty) {
      // When text changes from non-empty to empty,
      // it indicates a delete operation
      onBackspace(index);
    }
    super.value = newValue;
  }
}

class OtpPage extends ConsumerWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Listen to OTP state
    final otpState = ref.watch(otpViewModelProvider);
    final viewModel = ref.read(otpViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFF09021E), // Very dark purple background
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar(
        key: const Key('otp_app_bar'),
        onBackPressed: () {},
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Text(
                viewModel.otpType == 'email'
                    ? LocalizationService.translate('check_your_email')
                    : LocalizationService.translate('check_your_phone'),
                key: const Key('otp_page_title'),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9C6AFF), // Bright purple
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Text(
                  '''${LocalizationService.translate('please_enter_code')} ${viewModel.otpType == 'email' ? otpState.email : otpState.phone}''',
                  key: const Key('otp_page_subtitle'),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    height: 1.2,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.visible,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                LocalizationService.translate('code'),
                key: const Key('otp_code_label'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const OtpInputField(
                key: Key('otp_input_field'),
              ),
              const SizedBox(height: 16),
              VerifyButton(
                key: const Key('verify_button'),
                onPressed: () {
                  viewModel.verifyOtp(context);
                },
              ),
              const SizedBox(height: 16),
              ResendRow(
                key: const Key('resend_row'),
                onResend: () {
                  // Resend OTP logic
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// OTP input field component
class OtpInputField extends StatefulWidget {
  const OtpInputField({super.key});

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  // Controllers for 6 input fields
  late List<OtpTextEditingController> controllers;
  // Focus nodes for 6 input fields
  late List<FocusNode> focusNodes;

  @override
  void initState() {
    super.initState();

    // Initialize focus nodes
    focusNodes = List.generate(6, (index) => FocusNode());

    // Initialize controllers and set backspace handler
    controllers = List.generate(
      6,
      (index) => OtpTextEditingController(
        index: index,
        onBackspace: (idx) {
          // When backspace is pressed and current field is empty,
          // move focus to previous field
          if (idx > 0) {
            focusNodes[idx - 1].requestFocus();
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    // Release resources
    for (final controller in controllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate width of each input field (considering spacing)
        final availableWidth = constraints.maxWidth;
        final boxWidth =
            (availableWidth - (5 * 8)) / 6; // 5 spaces, 6 input fields

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            6,
            (index) => SizedBox(
              width: boxWidth,
              height: boxWidth,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF140F29),
                  border: Border.all(color: const Color(0xFF4A148C)),
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                ),
                child: Consumer(
                  builder: (context, ref, child) {
                    return TextField(
                      controller: controllers[index],
                      focusNode: focusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        counterText: '',
                        border: InputBorder.none,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      onChanged: (value) {
                        // Update OTP value in ViewModel
                        ref
                            .read(otpViewModelProvider.notifier)
                            .updateOtpDigit(index, value);

                        // If a digit is entered, automatically
                        //move to next field
                        if (value.isNotEmpty && index < 5) {
                          focusNodes[index + 1].requestFocus();
                        } else if (value.isEmpty && index > 0) {
                          focusNodes[index - 1].requestFocus();
                        }
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Verify button component
class VerifyButton extends StatelessWidget {
  const VerifyButton({
    required this.onPressed,
    super.key,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              const Color(0xFF371F66), // Purple color as per design
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        child: Text(
          LocalizationService.translate('verify_code'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// Resend component
class ResendRow extends StatelessWidget {
  const ResendRow({
    required this.onResend,
    super.key,
  });

  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          LocalizationService.translate('did_not_receive'),
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
        TextButton(
          onPressed: onResend,
          child: Text(
            LocalizationService.translate('resend_link'),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9C6AFF), // 亮紫色
            ),
          ),
        ),
      ],
    );
  }
}
