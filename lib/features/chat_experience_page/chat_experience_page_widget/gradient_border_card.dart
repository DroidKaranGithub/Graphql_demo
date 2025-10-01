import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_experience_page/chat_experience_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class GradientBorderCard extends ConsumerWidget {
  const GradientBorderCard({
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.index,
    this.onTap,
    super.key,
  });
  final String icon;
  final String title;
  final String subTitle;
  final VoidCallback? onTap;
  final int? index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(chatExperienceViewModelProvider);
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      decoration: BoxDecoration(
        gradient: vm.selectedIndex == index
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF9557F1),
                  Color(0xFFFFFFFF),
                ],
              )
            : null,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(0.5),
          padding: const EdgeInsets.symmetric(
            vertical: 25,
            horizontal: 16,
          ),
          decoration: BoxDecoration(
            color: vm.selectedIndex != index
                ? Colors.white.withValues(alpha: 0.05)
                : ColorConst.btnBgColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: SvgPicture.asset(
                        icon,
                        colorFilter: ColorFilter.mode(
                          vm.selectedIndex == index
                              ? ColorConst.gradientColor2
                              : Colors.white.withValues(
                                  alpha: 0.5,
                                ),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            title,
                            style: size14W700(
                              textColor: Colors.white,
                              lineHeight: 1.28,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            subTitle,
                            style: size14W400(
                              textColor: Colors.white70,
                              lineHeight: 1.28,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              SvgPicture.asset(
                semanticsLabel: LocalizationService.translate(
                  'option_checked_unchecked_icons',
                ),
                vm.selectedIndex == index
                    ? ImageConst.radioCheckedIcon
                    : ImageConst.radioUnCheckedIcon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
