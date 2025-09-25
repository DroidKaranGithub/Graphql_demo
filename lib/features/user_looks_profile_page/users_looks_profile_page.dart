import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/user_looks_profile_page/widgets/videos_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class UsersLooksProfile extends ConsumerWidget {
  const UsersLooksProfile({
    required this.chatDataList,
    super.key,
  });
  final ChatDataList chatDataList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConst.appBgColor2,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        GradientBorderAvatar(
                          height: 80,
                          width: 80,
                          imageUrl: chatDataList.image,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          chatDataList.name ?? '',
                          style: size14W700(
                            textColor: Colors.white,
                            letterSpacing: 1.28,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 52,
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                       behavior: HitTestBehavior.translucent,
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConst.appBarBgColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: 0.1,
                            ),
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
                              semanticsLabel:
                                  LocalizationService.translate('video'),
                              LocalizationService.translate('video'),
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: GestureDetector(
                       behavior: HitTestBehavior.translucent,
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConst.appBarBgColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: 0.1,
                            ),
                          ),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.call, color: Colors.white),
                            const SizedBox(height: 4),
                            Text(
                              semanticsLabel:
                                  LocalizationService.translate('call'),
                              LocalizationService.translate('call'),
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: GestureDetector(
                       behavior: HitTestBehavior.translucent,
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConst.appBarBgColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: 0.1,
                            ),
                          ),
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                              semanticsLabel: LocalizationService.translate(
                                'chat_bubble_icon',
                              ),
                              ImageConst.chatBubbleCllIcons,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              semanticsLabel: LocalizationService.translate(
                                'chat',
                              ),
                              LocalizationService.translate('chat'),
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    semanticsLabel: LocalizationService.translate('video'),
                    LocalizationService.translate('video'),
                    style: size14W700(
                      textColor: ColorConst.gradientColor1,
                    ),
                  ),
                  Text(
                    semanticsLabel: LocalizationService.translate('see_all'),
                    LocalizationService.translate('see_all'),
                    style: size14W700(
                      textColor: Colors.white.withValues(
                        alpha: 0.5,
                      ),
                      letterSpacing: 0.29,
                    ),
                  ),
                ],
              ),
              const VideosListWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
