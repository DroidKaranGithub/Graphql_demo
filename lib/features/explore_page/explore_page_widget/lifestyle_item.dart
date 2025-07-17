import 'package:flutter/material.dart';

import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class LifeStyleItem extends ConsumerWidget {
  const LifeStyleItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 500,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const GradientBorderAvatar(
                    imageUrl: ImageConst.lily1,
                  ), // Custom avatar widget
                  const SizedBox(
                    width: 8,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Lily Martinez',
                        style: size14W700(
                          textColor: Colors.white,
                          lineHeight: 1.28,
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        '@lilymartinez',
                        style: size14W500(
                          lineHeight: 1.28,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                tooltip: LocalizationService.translate(
                  'more_option_icon',
                ),
                onPressed: () {},
                icon: SvgPicture.asset(
                  ImageConst.moreHorizIcon,
                  semanticsLabel: LocalizationService.translate(
                    'more_option_icon',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                semanticLabel: LocalizationService.translate(
                  'lifestyle_user_image',
                ),
                ImageConst.lily,
                fit: BoxFit.fill,
                width: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
