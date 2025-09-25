import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_one/video_consent.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class VideoConsentAgreementWidget extends ConsumerWidget {
  const VideoConsentAgreementWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    final dashBoardState = ref.watch(dashboardViewModelProvider);

    // Trigger camera init if needed
    if (vm.controller == null || !vm.controller!.value.isInitialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        vm.initCamera();
      });
    }
    // if (!state.isConsentLoading && state.consentText == null) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) async {
    //     try {
    //       await vm.createConsent();
    //     } catch (e) {
    //       if (context.mounted) {
    //         ScaffoldMessenger.of(context).showSnackBar(
    //           SnackBar(content: Text('Failed to load consent: $e')),
    //         );
    //       }
    //     }
    //   });
    // }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              vm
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
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 2,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 5,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(
                        Radius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Container(
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: 0.5,
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(12),
                      ),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: state.progress.clamp(0.0, 1.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            'Video Consent Agreement',
            style: size14W700(
              textColor: Colors.white,
              lineHeight: 1.29,
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            '''
AvatarConnex requires video consent and ID validation for a comprehensive verification process to ensure the authenticity and safety for influencers, and helps prevent misuse of the platform. Your information will be securely uploaded and is only used for verification purposes.''',
            style: size14W400(
              textColor: Colors.white,
              lineHeight: 1.29,
              letterSpacing: 0.28,
            ),
          ),
          const SizedBox(
            height: 15,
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
                  'Preparation Instructions',
                  style: size18W700(
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  'Before you begin, please make sure:',
                  style: size14W400(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                    letterSpacing: 0.28,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    SvgPicture.asset(ImageConst.lenceIcon),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Your face is clearly visible (front-facing)',
                      style: size14W400(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                        letterSpacing: 0.28,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    SvgPicture.asset(ImageConst.brightnessIcon),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      'You re in a well-lit space',
                      style: size14W400(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                        letterSpacing: 0.28,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    SvgPicture.asset(
                      height: 22,
                      width: 22,
                      ImageConst.micWhiteIcon,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Your microphone is working properly',
                      style: size14W400(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                        letterSpacing: 0.28,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                Text(
                  '''
When youre ready, press "Continue" and read the consent statement displayed on the screen.''',
                  style: size14W400(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                    letterSpacing: 0.28,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
//

                const SizedBox(
                  height: 20,
                ),
                // if (!state.isRecording && state.isRecordingStop)

                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const VideoConsentWidget(),
                      ),
                    );
                  },
                  // onTap: state.isLoading
                  //     ? null
                  //     : () async {
                  //         if (!state.isRecording && !state.isRecordingStop) {
                  //           await vm.startRecording();
                  //         } else if (!state.isRecording &&
                  //             state.isRecordingStop) {
                  //           await vm.stopPalying();
                  //           // vm.nextSubStep(2);
                  //           final userId =
                  //               dashBoardState.loginUserData?.data?.me?.id;
                  //           await vm.uploadVideo(userId: userId!);
                  //         } else {
                  //           await vm.stopRecording();
                  //         }
                  //       },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color:
                          state.isLoading ? Colors.grey : ColorConst.btnBgColor,
                      borderRadius: BorderRadius.circular(8),
                      gradient: state.isLoading
                          ? null
                          : const LinearGradient(
                              colors: [
                                ColorConst.gradientColor1,
                                ColorConst.gradientColor2,
                              ],
                            ),
                    ),
                    child: Center(
                      child: state.isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Continue',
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
                  onTap: vm.cancelAndRetry,
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: ColorConst.btnBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        'Cancel',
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
