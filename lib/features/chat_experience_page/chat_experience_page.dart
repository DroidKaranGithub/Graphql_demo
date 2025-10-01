import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_experience_page/chat_experience_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/chat_experience_page/chat_experience_page_widget/gradient_border_card.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChatExperiencePage extends ConsumerWidget {
  const ChatExperiencePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(chatExperienceViewModelProvider.notifier);
    final state = ref.watch(chatExperienceViewModelProvider);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          appBar: AppBar(
            backgroundColor: ColorConst.appBgColor,
            leading: IconButton(
              tooltip: LocalizationService.translate('back_arrow'),
              onPressed: () {
                context.pop();
              },
              icon: Icon(
                semanticLabel: LocalizationService.translate('back_arrow'),
                Icons.arrow_back,
                color: Colors.white,
              ),
            ),
            title: Text(
              semanticsLabel: LocalizationService.translate('chat_experience'),
              'Chat Experience',
              style: size18W700(
                textColor: Colors.white,
                letterSpacing: 0.2,
              ),
            ),
            centerTitle: true,
            // title: SvgPicture.asset(
            //   ImageConst.appBarLogo,
            // ),
            // actions: [
            //   Padding(
            //     padding: const EdgeInsets.all(8),
            //     child: Text(
            //       'Done',
            //       style: size14W700(
            //         textColor: ColorConst.lineBgColor,
            //         letterSpacing: 0.2,
            //       ),
            //     ),
            //   ),
            // ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 20,
              horizontal: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // const SizedBox(
                //   height: 10,
                // ),
                // SvgPicture.asset(ImageConst.chatExperienceIcon),
                // const SizedBox(
                //   height: 30,
                // ),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'customize_your_chat_exp',
                  ),
                  LocalizationService.translate(
                    'customize_your_chat_exp',
                  ),
                  style: size14W400(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'choose_an_exp',
                  ),
                  LocalizationService.translate(
                    'choose_an_exp',
                  ),
                  style: size14W700(
                    textColor: ColorConst.gradientColor1,
                    lineHeight: 1.29,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                GradientBorderCard(
                  icon: ImageConst.chatBottomUnselectedIcon,
                  title: 'Text Replies',
                  subTitle: '''
    Avatars will prioritize text message replies when chatting with you.''',
                  index: 0,
                  onTap: () => vm.changeIndex(0),
                ),
                GradientBorderCard(
                  icon: ImageConst.graphicEqIcon,
                  title: 'Audio Replies',
                  subTitle: '''
    Avatars will prioritize audio message replies when chatting with you.''',
                  index: 1,
                  onTap: () => vm.changeIndex(1),
                ),
                GradientBorderCard(
                  icon: ImageConst.playCircleIcon,
                  title: 'Video Replies',
                  subTitle: '''
    Avatars will prioritize video message replies when chatting with you.''',
                  index: 2,
                  onTap: () => vm.changeIndex(2),
                ),
                GradientBorderCard(
                  icon: ImageConst.mixRepliesIcon,
                  title: 'Mix Replies',
                  subTitle: '''
    Avatars will reply with a mix of text, audio, and video messages and allow you to choose which to accept.''',
                  index: 3,
                  onTap: () => vm.changeIndex(3),
                ),
              ],
            ),
          ),
        ),
        if (state.isLoading)
          Container(
            color: Colors.transparent,
            height: double.infinity,
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }
}
