import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RoundGradientWidget extends ConsumerWidget {
  const RoundGradientWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        gradient: const LinearGradient(
          colors: [
            ColorConst.gradientColor1,
            ColorConst.gradientColor2,
          ],
        ),
      ),
      child: const Icon(
        Icons.call_end_outlined,
        color: Colors.white,
      ),
    );
  }
}
