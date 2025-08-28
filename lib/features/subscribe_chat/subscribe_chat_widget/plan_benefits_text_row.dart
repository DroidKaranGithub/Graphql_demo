import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlanBenefitsTextRow extends ConsumerWidget {
  const PlanBenefitsTextRow({
    required this.title,
    required this.subTitle,
    super.key,
  });
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.check_circle,
          color: ColorConst.gradientColor1,
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: size18W700(
                  textColor: Colors.white,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                subTitle,
                style: size16W400(
                  textColor: Colors.white70,
                  lineHeight: 1.25,
                  letterSpacing: 0.24,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
