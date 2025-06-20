import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class AccountMenuItemCard extends ConsumerWidget {
  const AccountMenuItemCard({
    required this.title,
    required this.showArrowIcon,
    this.imageIcon,
    super.key,
  });
  final String title;
  final String? imageIcon;
  final bool showArrowIcon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      color: ColorConst.cardBgColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (imageIcon != null)
                SvgPicture.asset(
                  imageIcon!,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                )
              else
                const Icon(
                  Icons.logout,
                  color: ColorConst.logoutIconTextColor,
                ),
              const SizedBox(
                width: 10,
              ),
              Text(
                title,
                style: size14W700(
                  lineHeight: 1.29,
                  textColor: imageIcon == null
                      ? ColorConst.logoutIconTextColor
                      : Colors.white,
                ),
              ),
            ],
          ),
          if (showArrowIcon)
            const Icon(
              Icons.arrow_forward_ios_outlined,
              color: Colors.white,
            ),
        ],
      ),
    );
  }
}
