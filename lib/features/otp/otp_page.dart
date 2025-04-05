import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/otp/otp_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 自定義的 TextEditingController，用於處理刪除鍵
class OtpTextEditingController extends TextEditingController {
  final int index;
  final void Function(int) onBackspace;
  
  OtpTextEditingController({required this.index, required this.onBackspace, String? text}) : super(text: text);
  
  @override
  set value(TextEditingValue newValue) {
    // 檢測是否是刪除操作
    if (text.isNotEmpty && newValue.text.isEmpty) {
      // 當文本從非空變為空時，表示刪除操作
      onBackspace(index);
    }
    super.value = newValue;
  }
}

class OtpPage extends ConsumerWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 監聽 OTP 狀態
    final otpState = ref.watch(otpViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF09021E), // 非常深的紫色背景
      extendBodyBehindAppBar: true,
      appBar: const CommonAppBar(
        key: Key('welcome_app_bar2'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                'Check Your Email',
                key: Key('otp_page_title'),
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9C6AFF), // 亮紫色
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Please enter the six-digit code sent to ${otpState.email}',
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
              
              // Code 標題和錯誤訊息並排
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Code',
                    key: Key('otp_code_label'),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  
                  // 顯示錯誤訊息
                  if (otpState.hasError)
                    Text(
                      otpState.errorMessage,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.red.shade400,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              const OtpInputField(
                key: Key('otp_input_field'),
              ),
              const SizedBox(height: 16),
              CommonButton(
                text: 'Verify Code',
                buttonKey: const Key('verify_button'),
                backgroundColor: otpState.isOtpComplete
                    ? const Color(0xFF9457F1) // 驗證碼完整時使用亮紫色
                    : const Color(0xFF250F4D), // 驗證碼不完整時使用深色
                onPressed: () async {
                  // 如果 OTP 不完整，不執行任何操作
                  if (!otpState.isOtpComplete) {
                    return;
                  }
                  
                  // 驗證 OTP 邏輯
                  final result = await ref.read(otpViewModelProvider.notifier).verifyOtp();
                  final bool isValid = result['success'] as bool;
                  final String message = result['message'] as String;
                  
                  // 更新錯誤狀態
                  if (!isValid) {
                    ref.read(otpViewModelProvider.notifier).setError(message);
                  } else {
                    // 清除錯誤狀態
                    ref.read(otpViewModelProvider.notifier).clearError();
                    
                    // 如果驗證成功，直接導航到下一個頁面，不顯示訊息
                    // TODO: 導航到下一個頁面
                  }
                },
              ),
              const SizedBox(height: 16),
              ResendRow(
                key: const Key('resend_row'),
                onResend: () {
                  // 重新發送 OTP 邏輯
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// OTP 輸入框組件
class OtpInputField extends ConsumerStatefulWidget {
  const OtpInputField({super.key});

  @override
  ConsumerState<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends ConsumerState<OtpInputField> {
  // 為每個輸入框創建 FocusNode
  late List<FocusNode> focusNodes;
  late List<OtpTextEditingController> controllers;

  // 處理刪除鍵的回調函數
  void handleBackspace(int index) {
    // 如果當前輸入框為空且不是第一個輸入框，則移動到上一個輸入框
    if (index > 0) {
      // 移動焦點到上一個輸入框
      focusNodes[index - 1].requestFocus();
    }
  }

  @override
  void initState() {
    super.initState();
    focusNodes = List.generate(6, (_) => FocusNode());
    controllers = List.generate(6, (index) => OtpTextEditingController(
      index: index,
      onBackspace: handleBackspace,
    ));
  }

  @override
  void dispose() {
    for (var node in focusNodes) {
      node.dispose();
    }
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final otpState = ref.watch(otpViewModelProvider);
    
    // 更新控制器的值
    for (int i = 0; i < 6; i++) {
      if (controllers[i].text != otpState.otpCode[i]) {
        controllers[i].text = otpState.otpCode[i];
      }
    }
    
    // 計算可用寬度和每個輸入框的大小
    return LayoutBuilder(
      builder: (context, constraints) {
        // 計算每個輸入框的寬度（考慮間距）
        final availableWidth = constraints.maxWidth;
        final boxWidth = (availableWidth - (5 * 8)) / 6; // 5個間距，6個輸入框

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            6,
            (index) => Container(
              width: boxWidth,
              height: boxWidth,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF140F29),
                  border: Border.all(color: const Color(0xFF4A148C)),
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                ),
                child: TextField(
                  focusNode: focusNodes[index],
                  controller: controllers[index],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: const InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  onChanged: (value) {
                    // 將輸入的數字保存到 state 中
                    ref.read(otpViewModelProvider.notifier).updateOtpDigit(index, value);
                    
                    // 如果輸入了數字，自動跳到下一個輸入框
                    if (value.isNotEmpty && index < 5) {
                      focusNodes[index + 1].requestFocus();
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

// 驗證按鈕組件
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
          backgroundColor: const Color(0xFF371F66), // 按設計稿指定的紫色
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        child: const Text(
          'Verify Code',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// 重新發送組件
class ResendRow extends StatelessWidget {
  const ResendRow({
    required this.onResend,
    super.key,
  });

  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Didn't receive anything?",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF828089),
            ),
          ),
          TextButton(
            onPressed: onResend,
            child: const Text(
              'Re-send Link',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF663CA6), // 更新的紫色
              ),
            ),
          ),
        ],
      ),
    );
  }
}
