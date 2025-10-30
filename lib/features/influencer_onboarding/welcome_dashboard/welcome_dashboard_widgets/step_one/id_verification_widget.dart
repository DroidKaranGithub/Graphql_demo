import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class IdVerificationWidget extends ConsumerWidget {
  const IdVerificationWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    final dashBoardState = ref.watch(dashboardViewModelProvider);

    return Stack(
      children: [
        SingleChildScrollView(
          physics: state.isLoading
              ? const NeverScrollableScrollPhysics()
              : const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    vm
                      ..goToMainStep(1)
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
                  'ID Verification',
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
          Please upload two images to complete the identity verification process.''',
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
                        'Image 1: Photo ID',
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        '''
          Please upload a government issued ID (Driver’s license, passport, state ID card)''',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      if (state.photoIdStep1 != null)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.file(
                                      state.photoIdStep1!,
                                      width: 80,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          state.photoIdStep1!.path
                                              .split('/')
                                              .last,
                                          style: size14W400(
                                            textColor: Colors.white,
                                            lineHeight: 1.29,
                                            letterSpacing: 0.28,
                                          ),
                                        ),
                                        Text(
                                          '''
${state.photoIdStep1!.lengthSync()}kb''',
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
                              width: 10,
                            ),
                            IconButton(
                              tooltip:
                                  LocalizationService.translate('delete_icon'),
                              onPressed: vm.deletePhotoId,
                              icon: SvgPicture.asset(
                                semanticsLabel: LocalizationService.translate(
                                  'delete_icon',
                                ),
                                ImageConst.deleteColorLogo,
                              ),
                            ),
                          ],
                        )
                      else
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () => vm.pickPhotoIdStep1(context),
                          child: Center(
                            child: SvgPicture.asset(
                              semanticsLabel: LocalizationService.translate(
                                'photo_upload_icon',
                              ),
                              ImageConst.photoIdLogo,
                            ),
                          ),
                        ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Image 2: Selfie with Photo ID',
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        '''
          Upload a photo holding an ID next to your face, making sure the document is readable.''',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      if (state.selfieWithId != null)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.file(
                                      state.selfieWithId!,
                                      width: 80,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          state.selfieWithId!.path
                                              .split('/')
                                              .last,
                                          style: size14W400(
                                            textColor: Colors.white,
                                            lineHeight: 1.29,
                                            letterSpacing: 0.28,
                                          ),
                                        ),
                                        Text(
                                          '${state.selfieWithId!.lengthSync()}kb',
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
                              tooltip:
                                  LocalizationService.translate('delete_icon'),
                              onPressed: vm.deleteSelfieWithId,
                              icon: SvgPicture.asset(
                                semanticsLabel: LocalizationService.translate(
                                  'delete_icon',
                                ),
                                ImageConst.deleteColorLogo,
                              ),
                            ),
                          ],
                        )
                      else
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: vm.pickSelfieWithId,
                          child: Center(
                            child: SvgPicture.asset(
                              semanticsLabel: LocalizationService.translate(
                                'photo_upload_icon',
                              ),
                              ImageConst.photoIdLogo,
                            ),
                          ),
                        ),
                      const SizedBox(
                        height: 30,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          vm
                            ..deletePhotoId()
                            ..deleteSelfieWithId();
                        },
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
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () async {
                          if (state.selfieWithId == null ||
                              state.photoIdStep1 == null) {
                            return;
                          }

                          final userId = dashBoardState.newLoginUserData?.id;
                          if (userId == null) return;

                          final resp = await vm.uploadPhotoIds(
                            userId,
                            state.photoIdStep1!,
                            state.selfieWithId!,
                          );

                          if (!context.mounted) return;

                          if (resp['error'] != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                behavior: SnackBarBehavior.floating,
                                content: Text(resp['error'].toString()),
                              ),
                            );
                            return;
                          }

                          vm..goToMainStep(0)
                          ..previousSubStep(0);

                          context.go(RoutePath.influencerOnBoardingWelcomePage);
                        },
                        child: AbsorbPointer(
                          absorbing: state.isLoading,
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              color: ColorConst.btnBgColor,
                              borderRadius: BorderRadius.circular(8),
                              gradient: state.selfieWithId != null &&
                                      state.photoIdStep1 != null
                                  ? const LinearGradient(
                                      colors: [
                                        ColorConst.gradientColor1,
                                        ColorConst.gradientColor2,
                                      ],
                                    )
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                'Save & Continue',
                                style: size18W700(
                                  textColor: Colors.white,
                                ),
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
          ),
        ),
        // if (state.isLoading)
        //   const Center(
        //     child: CircularProgressIndicator(),
        //   )
        if (state.isLoading)
          Positioned.fill(
            child: AbsorbPointer(
              child: Container(
                color: Colors.black45,
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              ),
            ),
          ),
      ],
    );
  }
}
