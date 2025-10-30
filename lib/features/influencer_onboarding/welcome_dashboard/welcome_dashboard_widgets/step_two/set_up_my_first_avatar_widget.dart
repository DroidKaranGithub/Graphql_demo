import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/widgets/custom_text_field.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/loading_overlay.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SetUpMyFirstAvatarWidget extends ConsumerWidget {
  const SetUpMyFirstAvatarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);

    return Stack(
      children: [
        AbsorbPointer(
          absorbing: state.isLoading,
          child: Padding(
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
                      ..resetStepTwo()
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
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'set_up_for_your_avatar',
                  ),
                  LocalizationService.translate(
                    'set_up_for_your_avatar',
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
                    'set_up_for_your_avatar_subtitle',
                  ),
                  LocalizationService.translate(
                    'set_up_for_your_avatar_subtitle',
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
                          'avtars_profile',
                        ),
                        LocalizationService.translate(
                          'avtars_profile',
                        ),
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'display_name',
                        ),
                        '${LocalizationService.translate(
                          'display_name',
                        )}*',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        hintText: 'Display Name',
                        textInputAction: TextInputAction.next,
                        controller: vm.displayNameController,
                        focusNode: vm.displayNameFocusNode,
                        maxLines: 1,
                        minLines: 1,
                        onChanged: (text) {},
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp('[a-zA-Z0-9 ]'),
                          ),
                          // limit to 50 characters
                          LengthLimitingTextInputFormatter(50),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'description',
                        ),
                        LocalizationService.translate(
                          'description',
                        ),
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        textInputAction: TextInputAction.done,
                        hintText: LocalizationService.translate(
                          'description',
                        ),
                        controller: vm.descriptionController,
                        focusNode: vm.descriptionFocusNode,
                        maxLines: 5,
                        minLines: 3,
                        onChanged: (text) {},
                        inputFormatters: [
                          // limit to 50000 characters
                          LengthLimitingTextInputFormatter(50000),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'display_image',
                        ),
                        'Display Image*',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      // GestureDetector(
                      //   behavior: HitTestBehavior.translucent,
                      //   onTap: vm.pickPhotoId,
                      //   child: Center(
                      //     child: SvgPicture.asset(
                      //       semanticsLabel: LocalizationService.translate(
                      //         'photo_upload_icon',
                      //       ),
                      //       ImageConst.photoIdLogo1,
                      //     ),
                      //   ),
                      // ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () => vm.pickPhotoId(context),
                        child: Center(
                          child: state.photoId == null
                              ? SvgPicture.asset(
                                  semanticsLabel: LocalizationService.translate(
                                    'photo_upload_icon',
                                  ),
                                  ImageConst.photoIdLogo1,
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    state.photoId!,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(
                        height: 30,
                      ),

                      ValueListenableBuilder<TextEditingValue>(
                        valueListenable: vm.displayNameController,
                        builder: (context, value, _) {
                          final hasName = value.text.trim().isNotEmpty;
                          final enabled = hasName && !state.isLoading;

                          return Semantics(
                            button: true,
                            enabled: enabled,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: enabled
                                  ? () async {
                                      try {
                                        await vm.submitStepTwoAndGoNext(
                                            state.photoId!,);
                                      } catch (e) {
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              behavior:
                                                  SnackBarBehavior.floating,
                                              content: Text(e.toString()),
                                            ),
                                          );
                                        }
                                      }
                                    }
                                  : null, // disabled
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: double.infinity,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  gradient: enabled
                                      ? const LinearGradient(
                                          colors: [
                                            ColorConst.gradientColor1,
                                            ColorConst.gradientColor2,
                                          ],
                                        )
                                      : null,
                                  color: enabled
                                      ? null
                                      : ColorConst.btnBgColor.withValues(
                                          alpha: 0.35,
                                        ),
                                ),
                                child: Center(
                                  child: Text(
                                    LocalizationService.translate(
                                      'save_continue',
                                    ),
                                    semanticsLabel:
                                        LocalizationService.translate(
                                      'save_continue',
                                    ),
                                    style: size18W700(
                                      textColor: enabled
                                          ? Colors.white
                                          : Colors.white.withValues(
                                              alpha: 0.5,
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(
                        height: 20,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          vm
                            ..resetStepTwo()
                            ..goToMainStep(0);
                          // context.pop();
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
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (state.isLoading) const LoadingOverlay(),
      ],
    );
  }
}
