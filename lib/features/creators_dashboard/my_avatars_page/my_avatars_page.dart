import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MyAvatarsPage extends ConsumerWidget {
  const MyAvatarsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                      semanticsLabel: LocalizationService.translate(
                          'my_avatar_text_logo',
                        ),
                    ImageConst.myAvatarsLogo,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: ColorConst.lineBgColor,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              color: ColorConst.lineBgColor,
              height: 2,
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 5,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            ImageConst.rubyA1Video,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ruby’s Lazy Saturday',
                                style: size20W500(
                                  textColor: Colors.white,
                                  lineHeight: 1.6,
                                ),
                              ),
                              Text(
                                'October 6, 2024',
                                style: size14W400(
                                  textColor: Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                                  lineHeight: 1.6,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            ImageConst.rubyA2Video,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ruby’s Apartment',
                                style: size20W500(
                                  textColor: Colors.white,
                                  lineHeight: 1.6,
                                ),
                              ),
                              Text(
                                'October 6, 2024',
                                style: size14W400(
                                  textColor: Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                                  lineHeight: 1.6,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            ImageConst.rubyA3Video,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ruby’s Night Out',
                                style: size20W500(
                                  textColor: Colors.white,
                                  lineHeight: 1.6,
                                ),
                              ),
                              Text(
                                'October 6, 2024',
                                style: size14W400(
                                  textColor: Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                                  lineHeight: 1.6,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              context.push(RoutePath.createMyAvatarPages);
                              
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: ColorConst.gradientColor1,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  '+ Create New',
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
                    const BottomPartWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
