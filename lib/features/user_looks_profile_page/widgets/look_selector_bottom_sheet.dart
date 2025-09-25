import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/video_audio_call_page/video_audi_call_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class LookSelectorBottomSheet extends ConsumerWidget {
  const LookSelectorBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.watch(videoAudiCallViewModelProvider);
    final state = ref.watch(videoAudiCallViewModelProvider.notifier);
    final looks = <Map<String, dynamic>>[
      {
        'title': 'Ruby’s Lazy Saturday',
        'image': ImageConst.d1,
      },
      {
        'title': 'Fresh Sunday',
        'image': ImageConst.d2,
      },
      {
        'title': "Ruby's Apartment",
        'image': ImageConst.d3,
      },
    ];
    return Container(
      height: 550,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                semanticsLabel: LocalizationService.translate('choose_look'),
                LocalizationService.translate('choose_look'),
                style: size14W700(
                  textColor: Colors.white,
                  lineHeight: 1.29,
                ),
              ),
              IconButton(
                tooltip: LocalizationService.translate('close_icon'),
                icon: SvgPicture.asset(
                  semanticsLabel: LocalizationService.translate('close_icon'),
                  ImageConst.closeRoundIcon,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 400,
            child: ListView.separated(
              clipBehavior: Clip.none,
              scrollDirection: Axis.horizontal,
              itemCount: looks.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return GestureDetector(
                   behavior: HitTestBehavior.translucent,
                  onTap: () {
                    state.selectedLookIndex(index);
                  },
                  child: Container(
                    width: 240,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: viewmodel.isLookSelectedIndex == index
                          ? Border.all(
                              color: ColorConst.gradientColor1,
                            )
                          : null,
                      image: DecorationImage(
                        image: AssetImage(looks[index]['image'].toString()),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(16),
                          ),
                        ),
                        child: Text(
                          looks[index]['title'].toString(),
                          style: size14W700(
                            textColor: Colors.white,
                            lineHeight: 1.29,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: viewmodel.isLookSelectedIndex == -1
                  ? ColorConst.btnBgColor
                  : ColorConst.gradientColor1,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              context.pop();
            },
            child: Text(
                semanticsLabel: LocalizationService.translate(
            'activated',
          ),
              LocalizationService.translate('activated'),
              style: size18W700(
                textColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
