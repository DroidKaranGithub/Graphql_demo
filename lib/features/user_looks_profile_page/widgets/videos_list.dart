import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class VideosListWidget extends ConsumerWidget {
  const VideosListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = [
      ImageConst.d1,
      ImageConst.d2,
      ImageConst.d3,
      ImageConst.d4,
      ImageConst.d5,
      ImageConst.d6,
    ];
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 1.5, mainAxisSpacing: 1.5,),
      itemCount: images.length,
      itemBuilder: (context, index) {
        return SvgPicture.asset(images[index]);
      },
    );
  }
}
