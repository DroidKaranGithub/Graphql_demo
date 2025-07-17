import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class BottomPartWidget extends ConsumerWidget {
  const BottomPartWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 20,
        ),
        const Divider(
          color: ColorConst.lineBgColor,
          height: 2,
        ),
        const SizedBox(
          height: 10,
        ),
        SvgPicture.asset(
          semanticsLabel: LocalizationService.translate(
                          'avatar_connex_logo',
                        ),
          ImageConst.avatarConnex1Logo,
        ),
        const SizedBox(
          height: 15,
        ),
        const Divider(
          color: ColorConst.lineBgColor,
          height: 2,
        ),
        const SizedBox(
          height: 15,
        ),
        Text(
          '© 2024 AI Avatar Enterprise, Inc. All Rights Reserved.',
          textAlign: TextAlign.center,
          style: size14W400(
            textColor: ColorConst.labelColor,
            lineHeight: 1.29,
            letterSpacing: 0.28,
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Privacy Policy',
              textAlign: TextAlign.center,
              style: size14W400(
                textColor: ColorConst.labelColor,
                lineHeight: 1.29,
                letterSpacing: 0.28,
              ),
            ),
            Text(
              'Terms of Service',
              textAlign: TextAlign.center,
              style: size14W400(
                textColor: ColorConst.labelColor,
                lineHeight: 1.29,
                letterSpacing: 0.28,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
