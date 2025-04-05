import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    ref.watch(otpViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF09021E), // 非常深的紫色背景
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          key: const Key('otp_back_button'),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // 返回上一頁
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Center(
          child: Text(
            '∞', // 無限符號作為替代圖標
            style: TextStyle(
              fontSize: 30,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: const [
          // 增加一個透明的按鈕來平衡布局
          IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.transparent),
            onPressed: null,
          ),
        ],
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
              const SizedBox(
                width: double.infinity,
                child: Text(
                  'Please enter the six-digit code sent to day***@email.com',
                  key: Key('otp_page_subtitle'),
                  style: TextStyle(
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
              const Text(
                'Code',
                key: Key('otp_code_label'),
                style: TextStyle(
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
                  // 驗證 OTP 邏輯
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
class OtpInputField extends StatefulWidget {
  const OtpInputField({super.key});

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  // 6個輸入框的控制器
  late List<OtpTextEditingController> controllers;
  // 6個輸入框的焦點
  late List<FocusNode> focusNodes;
  
  @override
  void initState() {
    super.initState();
    
    // 初始化焦點節點
    focusNodes = List.generate(6, (index) => FocusNode());
    
    // 初始化控制器，並設置刪除鍵處理函數
    controllers = List.generate(
      6,
      (index) => OtpTextEditingController(
        index: index,
        onBackspace: (idx) {
          // 當刪除鍵被按下且當前輸入框為空時，焦點移到前一個輸入框
          if (idx > 0) {
            focusNodes[idx - 1].requestFocus();
          }
        },
      ),
    );
  }
  
  @override
  void dispose() {
    // 釋放資源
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
                        // 更新 ViewModel 中的 OTP 值
                        ref.read(otpViewModelProvider.notifier).updateOtpDigit(index, value);
                        
                        // 如果輸入了數字，自動跳到下一個輸入框
                        if (value.isNotEmpty && index < 5) {
                          focusNodes[index + 1].requestFocus();
                        }
                        else if (value.isEmpty && index > 0) {
                          focusNodes[index - 1].requestFocus();
                        }
                      },
                    );
                  }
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Didn't receive anything?",
          style: TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
        TextButton(
          onPressed: onResend,
          child: const Text(
            'Re-send Link',
            style: TextStyle(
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
