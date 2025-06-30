import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/chat_logs_chat_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/widgets/flagged_dialogue.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class ChatListWidget extends ConsumerWidget {
  const ChatListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(chatPageViewModelProvider.notifier);
    final state = ref.read(chatPageViewModelProvider);
    // final messages =
    //     ref.watch(chatPageViewModelProvider).chatMessages.reversed.toList();
    final messages = ref
        .watch(
          chatPageViewModelProvider.select(
            (state) => state.chatMessages,
          ),
        )
        .reversed
        .toList();

    return Expanded(
      child: ListView.builder(
        clipBehavior: Clip.none,
        controller: vm.scrollController,
        reverse: true,
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        shrinkWrap: true,
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final msg = messages[index];
          return Stack(
            children: [
              GestureDetector(
                onTap: () {
                  debugPrint(
                    'Message tapped: ${msg.message} And Index: $index',
                  );
                  ref.read(selectedMessageProvider.notifier).state =
                      ref.read(selectedMessageProvider.notifier).state == null
                          ? msg
                          : null;
                },
                child: Column(
                  children: [
                    // Chat bubble
                    Align(
                      alignment: msg.isSender
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (ref.watch(selectedMessageProvider) == msg &&
                              msg.isSender &&
                              !msg.isFlagged)
                            IconButton(
                              onPressed: () {
                                showAdaptiveDialog<void>(
                                  context: context,
                                  builder: (context) => FlaggedDialog(
                                    index: index,
                                    message: msg,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.flag_outlined),
                            ),
                          if (msg.messageType == 'text')
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 5),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              constraints: const BoxConstraints(maxWidth: 320),
                              decoration: BoxDecoration(
                                color: msg.isSender
                                    ? ColorConst.fontAppColor
                                    : ColorConst.receiverBubbleColor,
                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(16),
                                  topRight: const Radius.circular(16),
                                  bottomRight: !msg.isSender
                                      ? const Radius.circular(16)
                                      : Radius.zero,
                                  // ignore: lines_longer_than_80_chars
                                  bottomLeft: msg.isSender
                                      ? const Radius.circular(16)
                                      : Radius.zero,
                                ),
                              ),
                              child: Text(
                                msg.message ?? '',
                                style: size14W400(
                                  textColor: Colors.white,
                                  lineHeight: 2.29,
                                ),
                              ),
                            )
                          else
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 5),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              constraints: const BoxConstraints(maxWidth: 320),
                              decoration: BoxDecoration(
                                color: msg.isSender
                                    ? ColorConst.fontAppColor
                                    : ColorConst.receiverBubbleColor,
                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(16),
                                  topRight: const Radius.circular(16),
                                  bottomRight: !msg.isSender
                                      ? const Radius.circular(16)
                                      : Radius.zero,
                                  // ignore: lines_longer_than_80_chars
                                  bottomLeft: msg.isSender
                                      ? const Radius.circular(16)
                                      : Radius.zero,
                                ),
                              ),
                            ),
                          if (ref.watch(selectedMessageProvider) == msg &&
                              !msg.isSender &&
                              !msg.isFlagged)
                            IconButton(
                              onPressed: () {
                                showAdaptiveDialog<void>(
                                  context: context,
                                  builder: (context) => FlaggedDialog(
                                    index: index,
                                    message: msg,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.flag_outlined),
                            ),
                        ],
                      ),
                    ),
                    if (msg.isFlagged)
                      Align(
                        alignment: msg.isSender
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.warning_amber_rounded,
                              size: 16,
                              color: Colors.white.withValues(
                                alpha: 0.50,
                              ),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              'Flagged',
                              style: size10W400(
                                textColor: Colors.white.withValues(
                                  alpha: 0.50,
                                ),
                                lineHeight: 1.60,
                                letterSpacing: 0.28,
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (ref.watch(selectedMessageProvider) == msg &&
                        msg.isSender)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () {},
                          icon: SvgPicture.asset(
                            ImageConst.frameIcon,
                          ),
                          label: GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              vm.isSuggestionClicked(
                                isClicked: !state.isSuggestionClick,
                              );
                            },
                            child: Text(
                              'How I’d Say It',
                              style: size14W400(
                                textColor: Colors.white,
                                lineHeight: 2.28,
                                letterSpacing: 0.28,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
