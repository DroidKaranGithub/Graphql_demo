import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_four/introductory_interview_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_one/id_verification_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_one/video_consent_agreement_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_three/personality_questionnaire_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_two/set_up_my_first_avatar_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_two/subscription_pricing.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_two/train_your_avatar_onboarding.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_two/video_upload_onboarding_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/welcome_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class CreatorsOnBoardiningWelcomePage extends ConsumerWidget {
  const CreatorsOnBoardiningWelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    return PopScope(
      canPop: false,
      child: Scaffold(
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
                        GradientBorderAvatar(
                          height: 30,
                          width: 30,
                          imageUrl: state.loginUserData?.profileImagePath,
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
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: ColorConst.lineBgColor,
                    ),
                  ],
                ),
              ),
              const Divider(
                color: ColorConst.lineBgColor,
                height: 2,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if (state.mainStepIndex == 0) const WelcomeWidget(),
                      if (state.mainStepIndex == 1 && state.subStepIndex == 1)
                        const VideoConsentAgreementWidget(),
                      if (state.mainStepIndex == 1 && state.subStepIndex == 2)
                        const IdVerificationWidget(),
                      if (state.mainStepIndex == 2 && state.subStepIndex == 1)
                        const SetUpMyFirstAvatarWidget(),
                      if (state.mainStepIndex == 2 && state.subStepIndex == 2)
                        const TrainYourAvatarOnboarding(),
                      if (state.mainStepIndex == 2 && state.subStepIndex == 3)
                        const VideoUploadWidgetOnBoarding(),
                      if (state.mainStepIndex == 2 && state.subStepIndex == 4)
                        const SubscriptionPricing(),
                      if (state.mainStepIndex == 3)
                        const PersonalityQuestionnairedWidget(),
                      if (state.mainStepIndex == 4 && state.subStepIndex == 1)
                        const IntroductoryInterviewWidget(),

                      // if (state.mainStepIndex == 4 &&
                      // state.subStepIndex == 2)
                      //   const Expanded(
                      //     child: IntroductoryInterviewChatPage(),
                      //   ),
                      const BottomPartWidget(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// const SizedBox(
//                       height: 20,
//                     ),
//                     const Divider(
//                       color: ColorConst.lineBgColor,
//                       height: 2,
//                     ),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     SvgPicture.asset(
//                       ImageConst.avatarConnex1Logo,
//                     ),
//                     const SizedBox(
//                       height: 15,
//                     ),
//                     const Divider(
//                       color: ColorConst.lineBgColor,
//                       height: 2,
//                     ),
//                     const SizedBox(
//                       height: 15,
//                     ),
//                     Text(
//                       '© 2024 AI Avatar Enterprise, Inc. All Rights 
// Reserved.',
//                       textAlign: TextAlign.center,
//                       style: size14W400(
//                         textColor: ColorConst.labelColor,
//                         lineHeight: 1.29,
//                         letterSpacing: 0.28,
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 15,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Text(
//                           'Privacy Policy',
//                           textAlign: TextAlign.center,
//                           style: size14W400(
//                             textColor: ColorConst.labelColor,
//                             lineHeight: 1.29,
//                             letterSpacing: 0.28,
//                           ),
//                         ),
//                         Text(
//                           'Terms of Service',
//                           textAlign: TextAlign.center,
//                           style: size14W400(
//                             textColor: ColorConst.labelColor,
//                             lineHeight: 1.29,
//                             letterSpacing: 0.28,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(
//                       height: 20,
//                     ),
