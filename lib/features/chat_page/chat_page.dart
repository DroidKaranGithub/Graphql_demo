import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/chat_page/widgets/message_type_selection_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/chat_logs_chat_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/widgets/chat_list_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/widgets/slide_to_cancel_shimmer.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/gradient_border_text_field.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/models/get_my_chatrooms/get_my_chatrooms.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/credit_balance_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ChatPage extends ConsumerStatefulWidget {
  const ChatPage({
    required this.chatDataList,
    super.key,
  });
  final GetMyChatrooms chatDataList;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  @override
  void initState() {
    super.initState();
    // run once after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(chatPageViewModelProvider.notifier).getChatroomMessagesCall(
            chatRoomid: widget.chatDataList.id!,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Trigger API call once when this page is opened
    final vm = ref.watch(chatPageViewModelProvider.notifier);
    final state = ref.watch(chatPageViewModelProvider);
    // final messages =
    //     ref.watch(chatPageViewModelProvider).chatMessages.reversed.toList();
    final isRecording = ref.watch(chatPageViewModelProvider).isRecording;
    final time =
        ref.watch(chatPageViewModelProvider.notifier).formattedRecordingTime;
    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          appBar: AppBar(
            backgroundColor: ColorConst.appBarBgColor,
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            leading: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                context.pop();
              },
              child: const Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
            ),
            title: Row(
              children: [
                GradientBorderAvatar(
                  height: 32,
                  width: 32,
                  imageUrl: widget.chatDataList.displayPictureUrl,
                ),
                const SizedBox(
                  width: 5,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.chatDataList.title ?? '',
                      style: size14W700(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                      ),
                    ),
                    Text(
                      widget.chatDataList.subtitle ?? '',
                      style: size14W500(
                        textColor: ColorConst.labelColor,
                        lineHeight: 1.29,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            centerTitle: false,
            actions: [
              Row(
                children: [
                  IconButton(
                    tooltip: LocalizationService.translate('video_cam_icon'),
                    onPressed: () {
                      showCallDialog(
                        context,
                        widget.chatDataList.title ?? '',
                        widget.chatDataList.subtitle ?? '',
                      );
                    },
                    icon: SvgPicture.asset(
                      semanticsLabel:
                          LocalizationService.translate('video_cam_icon'),
                      ImageConst.videoCamIcon,
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      context.push(RoutePath.addCredits);
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          semanticsLabel: LocalizationService.translate(
                            'credits_icon',
                          ),
                          ImageConst.stars,
                          height: 20,
                          width: 20,
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        CreditBalanceText(style: size14W700(
                            textColor: ColorConst.labelColor,
                            letterSpacing: 0.28,
                          ),),
                        // Text(
                        //   myCreditViewModel
                        //           .getCreditLogHistory?.remainingCredits
                        //           .toString() ??
                        //       '0',
                        //   style: size14W700(
                        //     textColor: ColorConst.labelColor,
                        //     letterSpacing: 0.28,
                        //   ),
                        // ),
                        const SizedBox(
                          width: 8,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: Column(
            children: [
              // Expanded(
              //   child: ListView.builder(
              //     controller: vm.scrollController,
              //     reverse: true,
              //     padding: const EdgeInsets.symmetric(horizontal: 10,
              //vertical: 10),
              //     shrinkWrap: true,
              //     itemCount: messages.length,
              //     itemBuilder: (context, index) {
              //       final msg = messages[index];
              //       return Align(
              //         alignment: msg.isSender
              //             ? Alignment.centerRight
              //             : Alignment.centerLeft,
              //         child: Container(
              //           margin: const EdgeInsets.symmetric(vertical: 5),
              //           padding: const EdgeInsets.symmetric(
              //             horizontal: 12,
              //             vertical: 8,
              //           ),
              //           constraints: const BoxConstraints(maxWidth: 320),
              //           decoration: BoxDecoration(
              //             color: msg.isSender
              //                 ? ColorConst.fontAppColor
              //                 : ColorConst.receiverBubbleColor,
              //             borderRadius: BorderRadius.only(
              //               topLeft: const Radius.circular(16),
              //               topRight: const Radius.circular(16),
              //               bottomRight: !msg.isSender
              //                   ? const Radius.circular(16)
              //                   : Radius.zero,
              //               bottomLeft: msg.isSender
              //                   ? const Radius.circular(16)
              //                   : Radius.zero,
              //             ),
              //           ),
              //           child: Text(
              //             msg.message ?? '',
              //             style: size14W400(
              //               textColor: Colors.white,
              //               lineHeight: 2.29,
              //             ),
              //           ),
              //         ),
              //       );
              //     },
              //   ),
              // ),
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
                        padding: const EdgeInsets.all(1.5), // Border thickness
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: ColorConst.cardBgColor,
                          ),
                          child: Center(
                            child: TextField(
                              controller: vm.chatController,
                              focusNode: vm.chatFocusnode,
                              textCapitalization: TextCapitalization.sentences,
                              maxLines: 5,
                              minLines: 1,
                              textInputAction: TextInputAction.send,
                              onTap: () {
                                vm.updateChatFieldFocus(isFocus: true);
                              },
                              onSubmitted: (value) {
                                if (value.isNotEmpty) {
                                  vm.addMessagetoSend(
                                    vm.chatController.text.trim(),
                                    widget.chatDataList.id!,
                                  );
                                  FocusScope.of(context).unfocus();
                                  // vm.addMessage(
                                  //   value,
                                  //   messageType: 'text',
                                  //   isSender: true,
                                  //   isFlagged: false,
                                  // );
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
                                                vm.addMessagetoSend(
                                                  vm.chatController.text.trim(),
                                                  widget.chatDataList.id!,
                                                );
                                                FocusScope.of(context)
                                                    .unfocus();
                                                // vm.addMessage(
                                                //   vm.chatController
                                                // .text.trim(),
                                                //   messageType: 'TEXT',
                                                //   isSender: true,
                                                //   isFlagged: false,
                                                // );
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
                height: 30,
              ),
            ],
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
        if (state.isSubmitted)
          Positioned(
            bottom: 100,
            right: 10,
            child: GestureDetector(
              onTap: () {
                debugPrint('OUT SIDE');
              },
              child: SelectMessageTypeWidget(
                name: widget.chatDataList.title!,
              ),
            ),
          ),
      ],
    );
  }

  void showCallDialog(BuildContext context, String name, String imageUrl) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            width: MediaQuery.sizeOf(context).width * 0.5,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  ColorConst.gradientColor1,
                  Colors.white,
                ], // Border gradient
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              margin: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                color: const Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 30),
                  GradientBorderAvatar(
                    height: 80,
                    width: 80,
                    imageUrl: imageUrl,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    name,
                    style: size32W600(
                      textColor: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                            context
                              ..push(
                                RoutePath.videoCallPage,
                                extra: widget.chatDataList,
                              )
                              ..pop();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 24,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              gradient: const LinearGradient(
                                colors: [
                                  ColorConst.gradientColor1,
                                  ColorConst.gradientColor2,
                                ],
                              ),
                            ),
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  semanticsLabel: LocalizationService.translate(
                                    'video_cam_icon',
                                  ),
                                  ImageConst.videoCamIcon,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Video',
                                  style: size14W700(
                                    textColor: Colors.white,
                                    letterSpacing: 0.28,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 24,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              children: [
                                const Icon(Icons.call, color: Colors.white),
                                const SizedBox(height: 4),
                                Text(
                                  'Call',
                                  style: size14W700(
                                    textColor: Colors.white,
                                    letterSpacing: 0.28,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        );
      },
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
                    message.message ?? '',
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
