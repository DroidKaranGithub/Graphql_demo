import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/features/success/success_page.dart';
import 'package:flutter_avatar_connex/features/verifyphone/verifyphone_state.dart';
import 'package:flutter_avatar_connex/features/verifyphone/verifyphone_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VerifyPhonePage extends ConsumerWidget {
  const VerifyPhonePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verifyPhoneState = ref.watch(verifyPhoneViewModelProvider);
    final viewModel = ref.read(verifyPhoneViewModelProvider.notifier);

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
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress bar
              ProgressBar(
                currentStep: verifyPhoneState.currentStep,
                totalSteps: 5,
              ),

              const SizedBox(height: 30),

              // Display different content based on current step
              Expanded(
                child: _buildStepContent(context, verifyPhoneState, viewModel),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(
    BuildContext context,
    VerifyPhoneState state,
    VerifyPhoneViewModel viewModel,
  ) {
    switch (state.currentStep) {
      case 1:
        return _buildAddPhoneStep1(context, state, viewModel);
      case 2:
        return _buildAddPhoneStep2(context, state, viewModel);
      case 3:
        return _buildVerifyPhoneStep1(context, state, viewModel);
      case 4:
        return _buildVerifyPhoneStep2(context, state, viewModel);
      case 5:
        // Navigate to success page
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.of(context).push<void>(
            MaterialPageRoute<void>(
              builder: (context) => const SuccessPage(),
            ),
          );
        });
        return Container();
      default:
        return Container();
    }
  }

  Widget _buildAddPhoneStep1(
    BuildContext context,
    VerifyPhoneState state,
    VerifyPhoneViewModel viewModel,
  ) {
    return Column(
      children: [
        // Top progress bar is already in parent component

        // Title area
        Padding(
          padding: const EdgeInsets.only(top: 60), // Move padding upward
          child: Text(
            semanticsLabel: LocalizationService.translate(
            'add_phone_number',
          ),
            LocalizationService.translate('add_phone_number'),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9557F1),
            ),
            textAlign: TextAlign.center,
          ),
        ),

        // Description text area
        // (use maxLines to limit text lines and enable word wrap)
        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: SizedBox(
            width: 250,
            child: Text(
               semanticsLabel: LocalizationService.translate(
            'optionally_add_phone_for_account_security_and_recovery',
          ),
              LocalizationService.translate(
                'optionally_add_phone_for_account_security_and_recovery',
              ),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.white,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),

        // Input field area
        Padding(
          padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                 semanticsLabel: LocalizationService.translate(
            'phone_number',
          ),
                LocalizationService.translate('phone_number'),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 48,
                child: TextField(
                  style: const TextStyle(color: Color(0xFF9557F1)),
                  onChanged: (value) => viewModel.updatePhoneNumber(value),
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: '(000) 000-0000',
                    hintStyle: const TextStyle(color: Color(0xFF9557F1)),
                    filled: true,
                    fillColor: const Color(0xFF1E1433),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF9557F1)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Fill space
        const Spacer(),

        // Bottom button area
        Padding(
          padding: const EdgeInsets.only(bottom: 62),
          child: Column(
            children: [
              TextButton(
                onPressed: () => viewModel.skipPhoneVerification(),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  semanticsLabel: LocalizationService.translate(
            'skip_for_now',
          ),
                  LocalizationService.translate('skip_for_now'),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: CommonButton(
                  semanticsLabel: LocalizationService.translate(
                    'send_code_button',
                  ),
                  text: LocalizationService.translate('send_code'),
                  onPressed: () => viewModel.nextStep(),
                  buttonKey: const Key('send_code_button'),
                  backgroundColor: const Color(0xFF9557F1),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Step 2: Add phone number (number already filled)
  Widget _buildAddPhoneStep2(
    BuildContext context,
    VerifyPhoneState state,
    VerifyPhoneViewModel viewModel,
  ) {
    return Column(
      children: [
        Text(
            semanticsLabel: LocalizationService.translate(
            'confirm_phone_number',
          ),
          LocalizationService.translate('confirm_phone_number'),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9557F1),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          semanticsLabel: LocalizationService.translate(
            'optionally_add_a_phone_number_for_account_security_and_recovery',
          ),
          LocalizationService.translate(
            'optionally_add_a_phone_number_for_account_security_and_recovery',
          ),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Text(
          semanticsLabel: LocalizationService.translate(
            'phone_number',
          ),
          LocalizationService.translate('phone_number'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: TextEditingController(text: state.phoneNumber),
          style: const TextStyle(color: Color(0xFF9557F1)),
          onChanged: (value) => viewModel.updatePhoneNumber(value),
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFF1E1433),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF9557F1)),
            ),
          ),
        ),
        const Spacer(),
        CommonButton(
          semanticsLabel: LocalizationService.translate(
            'confirm_button',
          ),
          text: LocalizationService.translate('confirm'),
          onPressed: () => viewModel.sendPhoneVerification(),
          buttonKey: const Key('confirm_button'),
          backgroundColor: const Color(0xFF9557F1),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // Step 3: Verify phone (empty input fields)
  Widget _buildVerifyPhoneStep1(
    BuildContext context,
    VerifyPhoneState state,
    VerifyPhoneViewModel viewModel,
  ) {
    return Column(
      children: [
        Text(
          semanticsLabel: LocalizationService.translate(
            'check_your_phone',
          ),
          LocalizationService.translate('check_your_phone'),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9557F1),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          semanticsLabel: LocalizationService.translate(
            'digit_code_that_was_just_sent',
          ),
          LocalizationService.translate(
            'please_enter_the_six-digit_code_that_was_just_sent.',
          ),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Text(
          semanticsLabel: LocalizationService.translate(
            'code',
          ),
          LocalizationService.translate('code'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        OtpInputField(
          onChanged: (otp) => viewModel.updateOtpCode(otp),
          key: const Key('otp_input_field'),
        ),
        const Spacer(),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: Text(
                semanticsLabel: LocalizationService.translate(
                  'resend_code',
                ),
                LocalizationService.translate('resend_code'),
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 8),
        CommonButton(
          semanticsLabel: LocalizationService.translate(
            'verfiy_code_button',
          ),
          text: LocalizationService.translate('verfiy_code'),
          onPressed: () => viewModel.nextStep(),
          buttonKey: const Key('verify_code_button'),
          backgroundColor: const Color(0xFF9557F1),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // Step 4: Verify phone (partially filled code)
  Widget _buildVerifyPhoneStep2(
    BuildContext context,
    VerifyPhoneState state,
    VerifyPhoneViewModel viewModel,
  ) {
    return Column(
      children: [
        Text(
          semanticsLabel: LocalizationService.translate(
            'check_your_phone',
          ),
          LocalizationService.translate('check_your_phone'),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9557F1),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          semanticsLabel: LocalizationService.translate(
            'please_enter_the_six_digit_code_that_was_just_sent',
          ),
          LocalizationService.translate(
            'please_enter_the_six_digit_code_that_was_just_sent',
          ),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Text(
          semanticsLabel: LocalizationService.translate(
            'code',
          ),
          LocalizationService.translate('code'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const FilledOtpInputField(
          key: Key('filled_otp_input_field'),
        ),
        const Spacer(),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: Text(
                semanticsLabel: LocalizationService.translate(
                  'resend_code',
                ),
                LocalizationService.translate('resend_code'),
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 8),
        CommonButton(
          semanticsLabel: LocalizationService.translate(
            'verfiy_code_button',
          ),
          text: LocalizationService.translate('verfiy_code'),
          onPressed: () => viewModel.verifyOtp(),
          buttonKey: const Key('verify_code_button_filled'),
          backgroundColor: const Color(0xFF9557F1),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

// OTP input field component
class OtpInputField extends StatefulWidget {
  const OtpInputField({
    this.onChanged,
    super.key,
  });
  final void Function(String)? onChanged;

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  final List<TextEditingController> controllers = List.generate(
    6,
    (index) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );

  @override
  void dispose() {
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
        final availableWidth = constraints.maxWidth;
        // 5 gaps, 6 input boxes
        final boxWidth = (availableWidth - (5 * 8)) / 6;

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
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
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
                    if (widget.onChanged != null) {
                      final otp = controllers.map((c) => c.text).join();
                      widget.onChanged!(otp);
                    }

                    if (value.isNotEmpty && index < 5) {
                      focusNodes[index + 1].requestFocus();
                    } else if (value.isEmpty && index > 0) {
                      focusNodes[index - 1].requestFocus();
                    }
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

// OTP input field with partially filled code
class FilledOtpInputField extends StatelessWidget {
  const FilledOtpInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        // 5 gaps, 6 input boxes
        final boxWidth = (availableWidth - (5 * 8)) / 6;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildDigitBox(boxWidth, '5'),
            _buildDigitBox(boxWidth, '6'),
            _buildDigitBox(boxWidth, '7'),
            _buildDigitBox(boxWidth, '1'),
            _buildDigitBox(boxWidth, '2'),
            _buildDigitBox(boxWidth, '3'),
          ],
        );
      },
    );
  }

  Widget _buildDigitBox(double width, String digit) {
    return Container(
      width: width,
      height: width,
      decoration: BoxDecoration(
        color: const Color(0xFF140F29),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          digit,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
