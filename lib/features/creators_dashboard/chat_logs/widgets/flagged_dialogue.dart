import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FlaggedDialog extends ConsumerWidget {
  const FlaggedDialog({
    required this.index,
    required this.message,
    super.key,
  });
  final ChatMessage message;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(chatPageViewModelProvider.notifier);
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ColorConst.gradientColor1,
              Colors.white,
            ],
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(
            16,
          ),
          decoration: BoxDecoration(
            color: ColorConst.cardBgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 30),
              Text(
                textAlign: TextAlign.center,
                'Are you sure you want to flag this message?',
                style: size20W500(
                  lineHeight: 1.40,
                  textColor: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  debugPrint(
                    'Flagging message: ${message.message} at index: $index',
                  );
                  vm.updateMessageFlag(
                    index: index,
                    isFlagged: true,
                  );
                  context.pop();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 15,
                  ),
                  decoration: BoxDecoration(
                    color: ColorConst.gradientColor1,
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                      colors: [
                        ColorConst.gradientColor1,
                        ColorConst.gradientColor2,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Yes',
                      style: size18W700(
                        textColor: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  context.pop();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 15,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: 0.10,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      'Cancel',
                      style: size18W700(
                        textColor: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
