import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class AccountTypeCardWidget extends ConsumerWidget {
  const AccountTypeCardWidget({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.label,
    required this.isCardSlected,
    super.key,
  });

  final String icon;
  final String title;
  final String subtitle;
  final String label;
  final bool isCardSlected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 5,
      ),
      decoration: BoxDecoration(
        gradient: isCardSlected == true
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
      child: Container(
        margin: const EdgeInsets.all(0.5),
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        decoration: BoxDecoration(
          color: isCardSlected != true
              ? Colors.white.withValues(alpha: 0.05)
              : ColorConst.btnBgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              semanticsLabel: label,
              icon,
            ),
            const SizedBox(width: 25),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2),
                  Text(
                    semanticsLabel: title,
                    title,
                    style: size18W700(
                      textColor: Colors.white,
                    
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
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
    );
  }
}
