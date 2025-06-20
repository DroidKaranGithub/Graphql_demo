import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/creators_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_avatar_connex/features/creators_onboarding/welcome_dashboard/welcome_dashboard_widgets/gradient_border_text_field.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

final selectedMessageProvider = StateProvider<ChatMessage?>((ref) => null);

class ChatLogsChatPage extends ConsumerWidget {
  const ChatLogsChatPage({
    required this.chatDataList,
    super.key,
  });
  final ChatDataList chatDataList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(chatPageViewModelProvider.notifier);
    final state = ref.watch(chatPageViewModelProvider);
    final messages =
        ref.watch(chatPageViewModelProvider).chatMessages.reversed.toList();

    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        ImageConst.avatarConnexLogo,
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            ImageConst.notificationsReadIcon,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const GradientBorderAvatar(
                            height: 30,
                            width: 30,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                const Divider(
                  color: ColorConst.lineBgColor,
                  height: 2,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  color: ColorConst.cardBgColor,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          context.pop();
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: ColorConst.labelColor,
                        ),
                      ),
                      Image.asset(
                        chatDataList.image ?? '',
                        height: 35,
                        width: 35,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        chatDataList.name ?? '',
                        style: size14W700(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  color: ColorConst.lineBgColor,
                  height: 2,
                ),
                Expanded(
                  child: ListView.builder(
                    clipBehavior: Clip.none,
                    controller: vm.scrollController,
                    reverse: true,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    shrinkWrap: true,
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      return Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              ref.read(selectedMessageProvider.notifier).state =
                                  msg;
                            },
                            child: Column(
                              children: [
                                // Chat bubble
                                Align(
                                  alignment: msg.isSender
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    constraints:
                                        const BoxConstraints(maxWidth: 320),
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
                                      msg.message,
                                      style: size14W400(
                                        textColor: Colors.white,
                                        lineHeight: 2.29,
                                      ),
                                    ),
                                  ),
                                ),
                                if (ref.watch(selectedMessageProvider) == msg)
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
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            gradient: const LinearGradient(
                              colors: [
                                ColorConst.gradientColor1,
                                ColorConst.gradientColor2,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                          padding:
                              const EdgeInsets.all(1.5), // Border thickness
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: ColorConst.cardBgColor,
                            ),
                            child: TextField(
                              controller: vm.chatController,
                              focusNode: vm.chatFocusnode,
                              maxLines: 5,
                              minLines: 1,
                              textInputAction: TextInputAction.send,
                              onTap: () {
                                vm.updateChatFieldFocus(isFocus: true);
                              },
                              onSubmitted: (value) {
                                if (value.isNotEmpty) {
                                  vm.addMessage(value, isSender: true);
                                }
                              },
                              decoration: InputDecoration(
                                hintText: 'Message...',
                                hintStyle: size14W400(
                                  lineHeight: 2.28,
                                  letterSpacing: 0.28,
                                  textColor: Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                                suffixIcon: vm.chatFocusnode.hasFocus
                                    ? GestureDetector(
                                        behavior: HitTestBehavior.translucent,
                                        onTap: () {
                                          if (vm
                                              .chatController.text.isNotEmpty) {
                                            vm.addMessage(
                                              vm.chatController.text.trim(),
                                              isSender: true,
                                            );
                                          }
                                        },
                                        child: SvgPicture.asset(
                                          ImageConst.sendMessageIcons,
                                          fit: BoxFit.scaleDown,
                                        ),
                                      )
                                    : null,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 5,
                                  horizontal: 12,
                                ),
                                border: InputBorder.none,
                              ),
                              style: size14W400(textColor: Colors.white),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SvgPicture.asset(
                        ImageConst.micIcon,
                        width: 50,
                        height: 50,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ),
        if (state.isSuggestionClick)
          Positioned.fill(
            child: GestureDetector(
              onTap: () {
                vm.isSuggestionClicked(isClicked: false);
                ref.read(selectedMessageProvider.notifier).state = null;
              },
              child: _buildBlurOverlay(
                context,
                ref.watch(selectedMessageProvider.notifier).state!,
                vm,
                ref,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildBlurOverlay(
    BuildContext context,
    ChatMessage message,
    ChatPageViewmodel vm,
    WidgetRef ref,
  ) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: Colors.black.withValues(
                  alpha: 0.4,
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: message.isSender
                        ? const Color(0xFF7F52FF)
                        : const Color(0xFF272737),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: const Radius.circular(16),
                      bottomRight: !message.isSender
                          ? const Radius.circular(16)
                          : Radius.zero,
                    ),
                  ),
                  child: Text(
                    message.message,
                    style: size14W400(
                      textColor: Colors.white,
                      lineHeight: 2.29,
                      letterSpacing: 0.28,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How would you adjust to sound more like your tone?',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.28,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      GradientBorderTextField(
                        hintText: 'Suggestion...',
                        controller: vm.controller1,
                        focusNode: vm.focusNode1,
                        onChanged: (text) {},
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              vm.isSuggestionClicked(isClicked: false);
                              ref.read(selectedMessageProvider.notifier).state =
                                  null;
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 15,
                              ),
                              decoration: BoxDecoration(
                                color: ColorConst.btnBgColor,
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
                          const SizedBox(
                            width: 15,
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              vm.isSuggestionClicked(isClicked: false);
                              ref.read(selectedMessageProvider.notifier).state =
                                  null;
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 15,
                              ),
                              decoration: BoxDecoration(
                                color: ColorConst.gradientColor1,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  'Save Response',
                                  style: size18W700(
                                    textColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
