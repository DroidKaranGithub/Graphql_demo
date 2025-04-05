import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/features/otp/otp_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
          icon: SvgPicture.asset(
            'assets/images/icons/arrow_back.svg',
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
          onPressed: () {
            // 返回上一頁
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Center(
          child: SvgPicture.asset(
            'assets/images/Logo.svg',
            height: 30,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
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
              const SizedBox(height: 6),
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
class OtpInputField extends StatelessWidget {
  const OtpInputField({super.key});

  @override
  Widget build(BuildContext context) {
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
                    // 如果輸入了數字，自動跳到下一個輸入框
                    if (value.isNotEmpty && index < 5) {
                      FocusScope.of(context).nextFocus();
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
