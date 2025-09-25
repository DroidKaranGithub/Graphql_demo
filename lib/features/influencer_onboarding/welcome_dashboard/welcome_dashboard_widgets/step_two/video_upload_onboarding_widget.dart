import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/loading_overlay.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class VideoUploadWidgetOnBoarding extends ConsumerWidget {
  const VideoUploadWidgetOnBoarding({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);

    final canUpload = state.videos.isNotEmpty && !state.isLoading;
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
                      ..goToMainStep(2)
                      ..previousSubStep(2);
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
                            color: ColorConst.lineBgColor,
                            strokeWidth: 1.2,
                            radius: Radius.circular(8),
                            dashPattern: [8, 3],
                          ),
                          child: Container(
                            height: 160,
                            margin: const EdgeInsets.symmetric(vertical: 30),
                            child: Center(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SvgPicture.asset(
                                    semanticsLabel:
                                        LocalizationService.translate(
                                      'profile_image_upload_logo',
                                    ),
                                    'assets/images/icons/account_box.svg',
                                  ),
                                  Text(
                                    semanticsLabel:
                                        LocalizationService.translate(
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
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                      // onPressed: vm.selectFileClick,
                                      onPressed: vm.pickVideos,
                                      child: Text(
                                        semanticsLabel:
                                            LocalizationService.translate(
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
                            const SizedBox(height: 20),
                            for (int i = 0; i < state.videos.length; i++) ...[
                              videoListRow(
                                name: state.videos[i].file.name,
                                thumb: state.videos[i].thumb,
                                onDelete: () => vm.removePickedVideoAt(i),
                              ),
                              const SizedBox(height: 20),
                            ],
                            const SizedBox(height: 30),
                          ],
                        ),
                      const SizedBox(
                        height: 40,
                      ),
                      // GestureDetector(
                      //   behavior: HitTestBehavior.translucent,
                      //   // onTap: () {
                      //   //   // context.pop();
                      //   // },
                      //   onTap: canUpload
                      //       ? () async {
                      //           try {
                      //             final resp = await
                      // vm.uploadStepTwoVideos();
                      //             final ok = resp['success'] == true;
                      //             final msg = (resp['message'] as String?) ??
                      //                 (ok ? 'Uploaded' : 'Upload failed');
                      //             if (context.mounted) {
                      //               ScaffoldMessenger.of(context)
                      //                   .showSnackBar(SnackBar(content:
                      // Text(msg)));
                      //             }
                      //             // if (ok && context.mounted) {
                      //             //   context.pop(); // or vm.nextSubStep(2);
                      //             // }
                      //           } catch (e) {
                      //             if (context.mounted) {
                      //               ScaffoldMessenger.of(context)
                      // .showSnackBar(
                      //                 SnackBar(content: Text(e.toString())),
                      //               );
                      //             }
                      //           }
                      //         }
                      //       : null,
                      //   child: Container(
                      //     width: double.infinity,
                      //     height: 50,
                      //     decoration: BoxDecoration(
                      //       color: ColorConst.btnBgColor,
                      //       borderRadius: BorderRadius.circular(8),
                      //     ),
                      //     child: Center(
                      //       child: Text(
                      //         semanticsLabel: LocalizationService.translate(
                      //           'save_continue',
                      //         ),
                      //         LocalizationService.translate(
                      //           'save_continue',
                      //         ),
                      //         style: size18W700(
                      //           textColor: Colors.white,
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),

                      Semantics(
                        button: true,
                        enabled: canUpload,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: canUpload
                              ? () async {
                                  try {
                                    final resp = await vm.uploadStepTwoVideos();
                                    final ok = resp['success'] == true;
                                    final msg = (resp['message'] as String?) ??
                                        (ok ? 'Uploaded' : 'Upload failed');
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          behavior: SnackBarBehavior.floating,
                                          content: Text(msg),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          behavior: SnackBarBehavior.floating,
                                          content: Text(e.toString()),
                                        ),
                                      );
                                    }
                                  }
                                }
                              : null, // disabled when no file or while loading
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              // enabled = gradient; disabled = dim solid color
                              gradient: canUpload
                                  ? const LinearGradient(
                                      colors: [
                                        ColorConst.gradientColor1,
                                        ColorConst.gradientColor2,
                                      ],
                                    )
                                  : null,
                              color: canUpload
                                  ? null
                                  : ColorConst.btnBgColor.withValues(
                                      alpha: 0.35,
                                    ),
                            ),
                            child: Center(
                              child: Text(
                                LocalizationService.translate('save_continue'),
                                semanticsLabel: LocalizationService.translate(
                                  'save_continue',
                                ),
                                style: size18W700(
                                  textColor: canUpload
                                      ? Colors.white
                                      : Colors.white.withValues(
                                          alpha: 0.5,
                                        ),
                                ),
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
                        onTap: vm.selectFileClick,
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
          ),
        ),
        if (state.isLoading) const LoadingOverlay(),
      ],
    );
  }
}

Widget videoListRow({
  required String name,
  required VoidCallback onDelete,
  Uint8List? thumb,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Expanded(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: thumb != null
                  ? Image.memory(
                      thumb,
                      width: 50,
                      height: 80,
                      fit: BoxFit.cover,
                    )
                  : Image.asset(
                      ImageConst.ruby, // fallback placeholder
                      width: 50, height: 80, fit: BoxFit.cover,
                    ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: size14W400(
                      textColor: Colors.white,
                      lineHeight: 1.29,
                      letterSpacing: 0.28,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    'Video',
                    style: size14W400(
                      textColor: Colors.white.withValues(alpha: 0.5),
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
      const SizedBox(width: 20),
      IconButton(
        tooltip: LocalizationService.translate('delete_icon'),
        onPressed: onDelete,
        icon: SvgPicture.asset(
          semanticsLabel: LocalizationService.translate('delete_icon'),
          ImageConst.deleteColorLogo,
        ),
      ),
    ],
  );
}
