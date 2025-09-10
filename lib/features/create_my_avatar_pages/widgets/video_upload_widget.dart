import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/create_my_avatar_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class VideoUploadWidget extends ConsumerWidget {
  const VideoUploadWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(createMyAvatarViewmodelProvider.notifier);
    final state = ref.watch(createMyAvatarViewmodelProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            semanticsLabel: LocalizationService.translate(
              'video_uploads',
            ),
            LocalizationService.translate(
              'video_uploads',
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
              'please_upload_atleast_one_video',
            ),
            LocalizationService.translate(
              'please_upload_atleast_one_video',
            ),
            style: size14W400(
              lineHeight: 1.29,
              textColor: Colors.white,
              letterSpacing: 0.42,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            semanticsLabel: LocalizationService.translate(
              'our_recommendation',
            ),
            LocalizationService.translate(
              'our_recommendation',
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
                    'select_files',
                  ),
                  LocalizationService.translate(
                    'select_files',
                  ),
                  style: size18W700(
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                if (!state.isFileSelectClick)
                  DottedBorder(
                    options: const RoundedRectDottedBorderOptions(
                      color: ColorConst.lineBgColor, // Your custom color
                      strokeWidth: 1.2,
                      radius: Radius.circular(8),
                      dashPattern: [8, 3],
                    ),
                    child: Container(
                      height: 160,
                      margin: const EdgeInsets.symmetric(vertical: 30),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SvgPicture.asset(
                              semanticsLabel: LocalizationService.translate(
                                'profile_image_upload_logo',
                              ),
                              'assets/images/icons/account_box.svg',
                            ),
                            Text(
                              semanticsLabel: LocalizationService.translate(
                                'upload_a_file',
                              ),
                              LocalizationService.translate(
                                'upload_a_file',
                              ),
                              style: size14W400(
                                lineHeight: 1.29,
                                letterSpacing: 0.28,
                                textColor: ColorConst.labelColor,
                              ),
                            ),
                            SizedBox(
                              width: 150,
                              height: 44,
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: ColorConst.lineBgColor,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: viewModel.selectFileClick,
                                child: Text(
                                  semanticsLabel: LocalizationService.translate(
                                    'select_file',
                                  ),
                                  LocalizationService.translate(
                                    'select_file',
                                  ),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      videoListRow(),
                      const SizedBox(
                        height: 20,
                      ),
                      videoListRow(),
                      const SizedBox(
                        height: 20,
                      ),
                      videoListRow(),
                      const SizedBox(
                        height: 20,
                      ),
                      videoListRow(),
                      const SizedBox(
                        height: 20,
                      ),
                      videoListRow(),
                      const SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                const SizedBox(
                  height: 40,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    context.pop();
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
                  onTap: viewModel.selectFileClick,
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
                          'cancel',
                        ),
                        LocalizationService.translate(
                          'cancel',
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

  Widget videoListRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
          tooltip: LocalizationService.translate(
            'delete_icon',
          ),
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
