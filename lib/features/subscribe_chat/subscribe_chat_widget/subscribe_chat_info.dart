import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/slide_subscribe_button.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubScribeChatInfo extends ConsumerWidget {
  const SubScribeChatInfo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Expanded(
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              ImageConst.subscribeChatCard,
              fit: BoxFit.fill,
              width: double.infinity,
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        SlideSubscribeButton(
          initialText: LocalizationService.translate('slide_to_subscribe'),
          confirmedText: LocalizationService.translate('chat_now'),
          onConfirm: () {
            // context.push(RoutePath.subscribeChatSuccess);
          },
        ),
      ],
    );
  }
}
