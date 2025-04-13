import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/features/verifyphone/verifyphone_state.dart';
import 'package:flutter_avatar_connex/features/verifyphone/verifyphone_viewmodel.dart';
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
              // 進度條
              ProgressBar(
                currentStep: verifyPhoneState.currentStep,
                totalSteps: 5,
                activeColor: Colors.white,
              ),
              
              const SizedBox(height: 30),
              
              // 根據當前步驟顯示不同的內容
              Expanded(
                child: _buildStepContent(context, verifyPhoneState, viewModel),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(BuildContext context, VerifyPhoneState state, VerifyPhoneViewModel viewModel) {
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
        return _buildSuccessStep(context, state, viewModel);
      default:
        return Container();
    }
  }

  Widget _buildAddPhoneStep1(BuildContext context, VerifyPhoneState state, VerifyPhoneViewModel viewModel) {
    return Column(
      children: [
        // 頂部進度條已經在父組件中
        
        // 標題區域
        Padding(
          padding: const EdgeInsets.only(top: 60), // 將 padding 往上移動
          child: const Text(
            'Add a Phone Number',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9557F1),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        // 說明文字區域（使用 maxLines 來限制文本行數，並設置文字自動換行）
        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: SizedBox(
            width: 250,
            child: const Text(
              'Optionally add a phone\nnumber for account security\nand recovery.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.white,
                height: 1.5,
              ),
              textAlign: TextAlign.center
            ),
          ),
        ),
        
        // 輸入框區域
        Padding(
          padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Phone Number',
                style: TextStyle(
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
        
        // 填充空間
        const Spacer(),
        
        // 底部按鈕區域
        Padding(
          padding: const EdgeInsets.only(bottom: 62),
          child: Column(
            children: [
              TextButton(
                onPressed: () => viewModel.skipPhoneVerification(),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Skip for Now',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: CommonButton(
                  text: 'Send Code',
                  onPressed: () => viewModel.nextStep(),
                  buttonKey: const Key('send_code_button'),
                  backgroundColor: const Color(0xFF9557F1),
                  textColor: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 48,
                  borderRadius: 8,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 步驟 2: 添加電話號碼（已填寫號碼）
  Widget _buildAddPhoneStep2(BuildContext context, VerifyPhoneState state, VerifyPhoneViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Confirm Phone Number',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9557F1),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Optionally add a phone\nnumber for account security\nand recovery.',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const Text(
          'Phone Number',
          style: TextStyle(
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
          text: 'Confirm',
          onPressed: () => viewModel.sendPhoneVerification(),
          buttonKey: const Key('confirm_button'),
          backgroundColor: const Color(0xFF9557F1),
          textColor: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 48,
          borderRadius: 8,
          isFullWidth: true,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // 步驟 3: 驗證電話（空白輸入框）
  Widget _buildVerifyPhoneStep1(BuildContext context, VerifyPhoneState state, VerifyPhoneViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Check your Phone',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9557F1),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Please enter the six-digit\ncode that was just sent.',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const Text(
          'Code',
          style: TextStyle(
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
              child: const Text(
                'Re-send Code',
                style: TextStyle(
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
          text: 'Verify Code',
          onPressed: () => viewModel.nextStep(),
          buttonKey: const Key('verify_code_button'),
          backgroundColor: const Color(0xFF9557F1),
          textColor: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 48,
          borderRadius: 8,
          isFullWidth: true,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // 步驟 4: 驗證電話（已填寫部分代碼）
  Widget _buildVerifyPhoneStep2(BuildContext context, VerifyPhoneState state, VerifyPhoneViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Check your Phone',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9557F1),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Please enter the six-digit\ncode that was just sent.',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const Text(
          'Code',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        FilledOtpInputField(
          key: const Key('filled_otp_input_field'),
        ),
        const Spacer(),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Re-send Code',
                style: TextStyle(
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
          text: 'Verify Code',
          onPressed: () => viewModel.verifyOtp(),
          buttonKey: const Key('verify_code_button_filled'),
          backgroundColor: const Color(0xFF9557F1),
          textColor: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 48,
          borderRadius: 8,
          isFullWidth: true,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // 步驟 5: 成功頁面
  Widget _buildSuccessStep(BuildContext context, VerifyPhoneState state, VerifyPhoneViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        const Text(
          'Success',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF9557F1),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 80),
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF9557F1),
              width: 2,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.check,
              size: 60,
              color: Color(0xFF9557F1),
            ),
          ),
        ),
        const SizedBox(height: 80),
        const Text(
          'Thank you for setting up Multi-\nfactor Authentication on AvatarConnex.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            height: 1.5,
          ),
        ),
        const Spacer(),
        CommonButton(
          text: 'Continue',
          onPressed: () {},
          buttonKey: const Key('continue_button'),
          backgroundColor: const Color(0xFF9557F1),
          textColor: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 48,
          borderRadius: 8,
          isFullWidth: true,
        ),
        const SizedBox(height: 24),
      ],
    );
  }


}

// OTP 輸入框組件
class OtpInputField extends StatefulWidget {
  final void Function(String)? onChanged;

  const OtpInputField({
    this.onChanged,
    super.key,
  });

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
    for (var controller in controllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final boxWidth = (availableWidth - (5 * 8)) / 6; // 5個間距，6個輸入框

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

// 已填寫部分代碼的 OTP 輸入框
class FilledOtpInputField extends StatelessWidget {
  const FilledOtpInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final boxWidth = (availableWidth - (5 * 8)) / 6; // 5個間距，6個輸入框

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
