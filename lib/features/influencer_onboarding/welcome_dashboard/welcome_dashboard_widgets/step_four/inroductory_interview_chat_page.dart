import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class IntroductoryInterviewChatPage extends ConsumerWidget {
  const IntroductoryInterviewChatPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final messages = ref
        .watch(creatorsOnboardingViewmodelProvider)
        .chatMessages
        .reversed
        .toList();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm.scrollController.animateTo(
        vm.scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
    return Scaffold(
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
              height: 10,
            ),
            const Divider(
              color: ColorConst.lineBgColor,
              height: 2,
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 10,
              ),
              color: const Color(0xFF0D0024),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      color: ColorConst.labelColor,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  SvgPicture.asset(
                 
                    ImageConst.introChatIcon,
                    height: 28,
                    width: 28,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    'Samantha',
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
                controller: vm.scrollController,
                reverse: true,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                    ),
                  );
                },
              ),
            ),
            Row(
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
                        maxLines: 5,
                        minLines: 1,
                        textInputAction: TextInputAction.send,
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
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 6,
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
                  semanticsLabel: LocalizationService.translate(
                            'mic_icon',
                          ),
                  ImageConst.micIcon,
                  width: 50,
                  height: 50,
                ),
              ],
            ),
            const BottomPartWidget(),
          ],
        ),
      ),
    );
  }
}
