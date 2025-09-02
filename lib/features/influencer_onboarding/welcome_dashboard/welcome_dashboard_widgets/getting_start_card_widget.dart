import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
 
class GettingStartCardWidget extends ConsumerWidget {
  const GettingStartCardWidget({
    required this.title,
    required this.subtitle,
    required this.time,
    this.onTap,
    this.isCompleted = false,
    this.stepIndex = 0,
    super.key,
  });
 
  final String? title;
  final String? subtitle;
  final String? time;
  final VoidCallback? onTap;
  final bool isCompleted;
  final int stepIndex;
 
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IgnorePointer(
      ignoring: isCompleted,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: isCompleted ? null : onTap,
        //  () {
        //   if (onTap != null) {
        //     onTap?.call();
        //   }
        // },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: isCompleted
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF9557F1),
                      Colors.white,
                    ],
                  )
                : null,
          ),
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.all(2),
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 25,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: isCompleted
                  ? const Color(0xFF381F66)
                  : ColorConst.cardBgColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title ?? '',
                      style: size12W900(
                        textColor: ColorConst.fontAppColor,
                        lineHeight: 1.33,
                        letterSpacing: 1.2,
                      ),
                    ),
                    if (isCompleted)
                      SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                          'check_circle_icon',
                        ),
                        ImageConst.checkCircleLogo,
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(
                          ColorConst.fontAppColor,
                          BlendMode.srcIn,
                        ),
                      )
                    else
                      Container(
                        height: 16,
                        width: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: ColorConst.fontAppColor),
                        ),
                      ),
                    // RadioTheme(
                    //   data: RadioThemeData(
                    //     fillColor: WidgetStateProperty.all(
                    //       ColorConst.lineBgColor,
                    //     ),
                    //   ),
                    //   child: Radio<int>(
                    //     value: 0,
                    //     groupValue: 1,
                    //     onChanged: (value) {},
                    //     activeColor: ColorConst.fontAppColor,
                    //   ),
                    // ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  subtitle ?? '',
                  style: size20W500(
                    textColor: Colors.white,
                    lineHeight: 1.60,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  isCompleted ? '' : time ?? '',
                  style: size14W400(
                    textColor: ColorConst.labelColor,
                    lineHeight: 1.60,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
