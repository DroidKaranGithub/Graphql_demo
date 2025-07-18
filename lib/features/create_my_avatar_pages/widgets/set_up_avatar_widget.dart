import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/create_my_avatar_viewmodel.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/widgets/custom_text_field.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SetUpAvatarWidget extends ConsumerWidget {
  const SetUpAvatarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(createMyAvatarViewmodelProvider.notifier);
    final state = ref.watch(
      createMyAvatarViewmodelProvider,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                  controller: viewModel.controller1,
                  focusNode: viewModel.focusNode1,
                  maxLines: 1,
                  minLines: 1,
                  onChanged: (text) {},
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
                  hintText: LocalizationService.translate(
                    'description',
                  ),
                  controller: viewModel.controller2,
                  focusNode: viewModel.focusNode2,
                  maxLines: 5,
                  minLines: 3,
                  onChanged: (text) {},
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'description',
                  ),
                  '${LocalizationService.translate(
                    'description',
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
                Container(
                  width: double.infinity,
                  height: MediaQuery.sizeOf(context).width * 0.99,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.black,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      ImageConst.rubyA2Video,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    viewModel.createAvatarSteps(state.createAvatarStep + 1);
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
                          'save_continue',
                        ),
                        LocalizationService.translate(
                          'save_continue',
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
