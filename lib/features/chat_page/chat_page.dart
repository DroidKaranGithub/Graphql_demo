import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ChatPage extends ConsumerWidget {
  const ChatPage({
    required this.chatDataList,
    super.key,
  });
  final ChatDataList chatDataList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(chatPageViewModelProvider.notifier);
    final messages =
        ref.watch(chatPageViewModelProvider).chatMessages.reversed.toList();

    return Scaffold(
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
              imageUrl: chatDataList.image,
            ),
            const SizedBox(
              width: 5,
            ),
            Column(
              children: [
                Text(
                  chatDataList.name ?? '',
                  style: size14W700(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                  ),
                ),
                Text(
                  chatDataList.id ?? '',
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
                onPressed: () {
                  showCallDialog(
                    context,
                    chatDataList.name ?? '',
                    chatDataList.image ?? '',
                  );
                },
                icon: SvgPicture.asset(
                  ImageConst.videoCamIcon,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.push(RoutePath.addCredits);
                },
                child: Row(
                  children: [
                    SvgPicture.asset(
                      ImageConst.stars,
                      height: 20,
                      width: 20,
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    Text(
                      '500',
                      style: size14W700(
                        textColor: ColorConst.labelColor,
                        letterSpacing: 0.28,
                      ),
                    ),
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
          Expanded(
            child: ListView.builder(
              controller: vm.scrollController,
              reverse: true,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              shrinkWrap: true,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return Align(
                  alignment: msg.isSender
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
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
                  ),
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
                    padding: const EdgeInsets.all(1.5), // Border thickness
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
                              messageType: 'text',
                              isSender: true,
                              isFlagged: false,
                            );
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
                                    if (vm.chatController.text.isNotEmpty) {
                                      vm.addMessage(
                                        vm.chatController.text.trim(),
                                        messageType: 'text',
                                        isSender: true,
                                        isFlagged: false,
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
            height: 30,
          ),
        ],
      ),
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
                          onTap: () {
                            context
                              ..push(
                                RoutePath.videoCallPage,
                                extra: chatDataList,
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
                                SvgPicture.asset(ImageConst.videoCamIcon),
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
}
