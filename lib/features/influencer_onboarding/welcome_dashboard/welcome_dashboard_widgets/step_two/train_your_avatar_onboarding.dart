import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/create_my_avatar_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

class TrainYourAvatarOnboarding extends ConsumerStatefulWidget {
  const TrainYourAvatarOnboarding({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TrainYourAvatarState();
}

class _TrainYourAvatarState extends ConsumerState<TrainYourAvatarOnboarding> {
  @override
  // void initState() {
  //   super.initState();
  //   Future.microtask(() {
  //     ref.read(createMyAvatarViewmodelProvider.notifier).initVideoPlayer();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final createMyAvatarState = ref.watch(createMyAvatarViewmodelProvider);
    final createMyAvatarViewmodel =
        ref.watch(createMyAvatarViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              vm
                ..goToMainStep(2)
                ..previousSubStep(1);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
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
                      'Back to Setup',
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
          Text(
            semanticsLabel: LocalizationService.translate(
              'train_your_avtar',
            ),
            LocalizationService.translate(
              'train_your_avtar',
            ),
            style: size14W700(
              lineHeight: 1.29,
              textColor: Colors.white,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            semanticsLabel: LocalizationService.translate(
              'train_your_avtar_description',
            ),
            LocalizationService.translate(
              'train_your_avtar_description',
            ),
            style: size14W400(
              lineHeight: 1.29,
              textColor: Colors.white,
              letterSpacing: 0.42,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: ColorConst.cardBgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'example_video',
                  ),
                  LocalizationService.translate(
                    'example_video',
                  ),
                  style: size18W700(
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                if (state.isVideoInitialized)
                  Stack(
                    children: [
                      SizedBox(
                        width:
                            createMyAvatarViewmodel.controller.value.size.width,
                        height: MediaQuery.sizeOf(context).height * 0.58,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: VideoPlayer(
                            createMyAvatarViewmodel.controller,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        top: 0,
                        child: IconButton(
                          tooltip: LocalizationService.translate(
                            'video_play_puase_icon',
                          ),
                          iconSize: 60,
                          onPressed: createMyAvatarViewmodel.startVideo,
                          icon: Icon(
                            createMyAvatarState.isPlaying
                                ? Icons.pause_circle
                                : Icons.play_circle_fill_outlined,
                            color: Colors.white.withValues(
                              alpha: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  const CircularProgressIndicator(),
                const SizedBox(
                  height: 30,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    createMyAvatarViewmodel.controller.pause();
                    vm.nextSubStep(3);
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: ColorConst.btnBgColor,
                      borderRadius: BorderRadius.circular(8),
                      gradient: const LinearGradient(
                        colors: [
                          ColorConst.gradientColor1,
                          ColorConst.gradientColor2,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        semanticsLabel: LocalizationService.translate(
                          'continue',
                        ),
                        LocalizationService.translate(
                          'continue',
                        ),
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {},
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: ColorConst.btnBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        semanticsLabel: LocalizationService.translate(
                          'cancle',
                        ),
                        LocalizationService.translate(
                          'cancle',
                        ),
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
