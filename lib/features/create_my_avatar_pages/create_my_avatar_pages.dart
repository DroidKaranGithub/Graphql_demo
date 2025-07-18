import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/create_my_avatar_viewmodel.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/widgets/set_up_avatar_widget.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/widgets/train_your_avatar.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/widgets/video_upload_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CreateMyAvatarPage extends ConsumerWidget {
  const CreateMyAvatarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(createMyAvatarViewmodelProvider.notifier);
    final state = ref.watch(createMyAvatarViewmodelProvider);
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
                      'dashboard_text_logo',
                    ),
                    ImageConst.dashboardLogo,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {},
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  if (state.createAvatarStep != 0) {
                    if (state.createAvatarStep == 2) {
                      viewModel.stopVideo();
                    }
                    viewModel.createAvatarSteps(state.createAvatarStep - 1);
                  } else {
                    context.pop();
                  }
                },
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.arrow_back_rounded,
                        color: ColorConst.labelColor,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'back_to_setup',
                        ),
                        LocalizationService.translate(
                          'back_to_setup',
                        ),
                        style: size14W400(
                          textColor: ColorConst.labelColor,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: viewModel.scrollController,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 5,
                    ),
                    if (state.createAvatarStep == 0)
                      const SetUpAvatarWidget()
                    else if (state.createAvatarStep == 1)
                      const TrainYourAvatar()
                    else if (state.createAvatarStep == 2)
                      const VideoUploadWidget(),
                    const SizedBox(
                      height: 20,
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
