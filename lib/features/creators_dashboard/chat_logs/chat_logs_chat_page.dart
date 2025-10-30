import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql/queries/get_chatroom_messages_list.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/widgets/chat_list_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/widgets/slide_to_cancel_shimmer.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/gradient_border_text_field.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

final selectedMessageProvider =
    StateProvider<Query$GetChatroomMessages$getChatroomMessages?>(
  (ref) => null,
);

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
    final isRecording = ref.watch(chatPageViewModelProvider).isRecording;
    final time =
        ref.watch(chatPageViewModelProvider.notifier).formattedRecordingTime;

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
                        semanticsLabel: LocalizationService.translate(
                          'avatar_connex_logo',
                        ),
                        ImageConst.avatarConnexLogo,
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            semanticsLabel: LocalizationService.translate(
                              'notification_icon',
                            ),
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
                        tooltip: LocalizationService.translate('back_arrow'),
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
                const ChatListWidget(),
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
                                  vm.addMessage(
                                    value,
                                    isSender: true,
                                    messageType: 'text',
                                    isFlagged: false,
                                  );
                                }
                              },
                              decoration: InputDecoration(
                                hintText: isRecording ? null : 'Message...',
                                hintStyle: size14W400(
                                  lineHeight: 2.28,
                                  letterSpacing: 0.28,
                                  textColor: Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                                prefixIcon: isRecording
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.mic,
                                              color: Colors.red,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              time,
                                              style: size14W700(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : null,
                                suffixIcon: isRecording
                                    ? const Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 10,
                                        ),
                                        child: SlideToCancelShimmer(),
                                      )
                                    : vm.chatFocusnode.hasFocus
                                        ? GestureDetector(
                                            behavior:
                                                HitTestBehavior.translucent,
                                            onTap: () {
                                              if (vm.chatController.text
                                                  .isNotEmpty) {
                                                vm.addMessage(
                                                  vm.chatController.text.trim(),
                                                  messageType: 'text',
                                                  isSender: true,
                                                  isFlagged: false,
                                                );
                                              }
                                            },
                                            child: SvgPicture.asset(
                                              semanticsLabel:
                                                  LocalizationService.translate(
                                                'send_message_icons',
                                              ),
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
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onLongPressStart: (details) {
                          debugPrint('Long press started');
                          vm.startRecording();
                        },
                        onLongPressEnd: (details) => vm.stopRecording(),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: state.isRecording ? Colors.white : null,
                          ),
                          child: SvgPicture.asset(
                            semanticsLabel: LocalizationService.translate(
                              'mic_icon',
                            ),
                            ImageConst.micIcon,
                            width: 50,
                            height: 50,
                          ),
                        ),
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
              behavior: HitTestBehavior.translucent,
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
    Query$GetChatroomMessages$getChatroomMessages message,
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
                    color: message.kind == Enum$ChatroomMessageKind.USER
                        ? const Color(0xFF7F52FF)
                        : const Color(0xFF272737),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: const Radius.circular(16),
                      bottomRight: message.kind != Enum$ChatroomMessageKind.USER
                          ? const Radius.circular(16)
                          : Radius.zero,
                    ),
                  ),
                  child: Text(
                    message.text ?? '',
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
