import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/custom_button_with_gradient.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_viewmodel.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/subscribe_chat_app_bar.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/subscribe_chat_info.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SubscribeChatPage extends ConsumerWidget {
  const SubscribeChatPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(subscribeChatViewModelProvider);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ref
              .read(subscribeChatViewModelProvider.notifier)
              .changePage(isChanged: false);
        }
      },
      child: Scaffold(
        backgroundColor: ColorConst.appBgColor,
        appBar: const SubscribeChatAppBar(),
        body: vm.isSubscribePage
            ? const SafeArea(child: SubScribeChatInfo())
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: MediaQuery.sizeOf(context).height / 1.8,
                        width: double.infinity,
                        color: ColorConst.cardBgColor,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            ImageConst.demoImage1Logo,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Ruby Collins',
                            style: size32W700(
                              textColor: Colors.white,
                            ),
                          ),
                          IconButton(
                            tooltip: LocalizationService.translate(
                              'favorite_heart_icon',
                            ),
                            onPressed: () {},
                            icon: const Icon(
                              Icons.favorite,
                              color: ColorConst.gradientColor1,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '@rubycollins',
                        style: size32W700(
                          textColor: ColorConst.gradientColor1,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        '''
      Just a Soal creator trying to show off my life at home in beautiful Los Angeles!🪴✨''',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.28,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            semanticsLabel: LocalizationService.translate(
                              'web_link_icon',
                            ),
                            ImageConst.linkIcon,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            'rubycollins.com',
                            style: size14W400(
                              textColor: ColorConst.gradientColor1,
                              lineHeight: 1.28,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            semanticsLabel: LocalizationService.translate(
                              'social_icon',
                            ),
                            ImageConst.socialIcon,
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Text(
                            '@ruby.collins',
                            style: size14W400(
                              textColor: ColorConst.gradientColor1,
                              lineHeight: 1.28,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            semanticsLabel: LocalizationService.translate(
                              'x_icon',
                            ),
                            ImageConst.xIcon,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            '@rubycollins.xo',
                            style: size14W400(
                              textColor: ColorConst.gradientColor1,
                              lineHeight: 1.28,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      CustomButtonWithGradient(
                        onPressed: () {
                          ref
                              .read(subscribeChatViewModelProvider.notifier)
                              .changePage(isChanged: true);
                        },
                        text: LocalizationService.translate('chat_now'),
                        useGradient: true,
                        margin: 0,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
