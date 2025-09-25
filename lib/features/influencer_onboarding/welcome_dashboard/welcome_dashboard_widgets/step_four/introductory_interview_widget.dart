import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class IntroductoryInterviewWidget extends ConsumerWidget {
  const IntroductoryInterviewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              // Mark step 4 as completed
              vm
                ..markStepAsCompleted(4)
                // Return to onboarding page
                ..goToMainStep(0)
                ..previousSubStep(0);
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
          SizedBox(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.58,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  height: 10,
                ),
                Column(
                  children: [
                    Text(
                      'Introductory Interview',
                      style: size32W600(
                        textColor: Colors.white,
                        lineHeight: 1.50,
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        '''This interview is a short personality profile conversation about yourself. You will type or record voice audio responses, and you can update content for profile at any time.''',
                        textAlign: TextAlign.center,
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    // context.push(RoutePath.introductoryInterviewchatPage);
                    vm.submitIntroductoryInterviewStep4(chatId: '1');
                    context.push(RoutePath.interviewSuccess);
                    // Mark step 4 as completed
                    // vm.markStepAsCompleted(4);
                    // // Return to onboarding page
                    // vm.goToMainStep(0);
                    // vm.previousSubStep(0);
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
                        'Continue',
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
        ],
      ),
    );
  }

  Widget videoListRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  ImageConst.ruby,
                  width: 50,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ruby_AtHome01.mp4',
                      style: size14W400(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                        letterSpacing: 0.28,
                      ),
                    ),
                    Text(
                      '3:05',
                      style: size14W400(
                        textColor: Colors.white.withValues(
                          alpha: 0.5,
                        ),
                        lineHeight: 1.29,
                        letterSpacing: 0.28,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 20,
        ),
        IconButton(
          tooltip: LocalizationService.translate('delete_icon'),
          onPressed: () {},
          icon: SvgPicture.asset(
            semanticsLabel: LocalizationService.translate(
              'delete_icon',
            ),
            ImageConst.deleteColorLogo,
          ),
        ),
      ],
    );
  }
}
