import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';

class NavigationButtons extends StatelessWidget {
  const NavigationButtons({
    required this.onBack,
    required this.onNext,
    super.key,
    this.backText = 'Back',
    this.nextText = 'Continue',
    this.backButtonKey,
    this.nextButtonKey,
  });

  final String backText;
  final VoidCallback onBack;
  final String nextText;
  final VoidCallback onNext;
  final Key? backButtonKey;
  final Key? nextButtonKey;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CommonButton(
            key: backButtonKey,
            text: backText,
            onPressed: onBack,
            backgroundColor: Colors.transparent,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CommonButton(
            key: nextButtonKey,
            text: nextText,
            onPressed: onNext,
            backgroundColor: const Color(0xFF9557F1),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
