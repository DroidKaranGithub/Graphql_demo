import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectMessageTypeWidget extends ConsumerWidget {
  const SelectMessageTypeWidget({
    required this.name,
    super.key,
  });
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(chatPageViewModelProvider.notifier);
    return Material(
      type: MaterialType.transparency,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10,
          sigmaY: 10,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(
              alpha: 0.4,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          debugPrint('Video Reply');
                          // vm.setResponseTypeAndSendMessage(
                          //   context,
                          //   Enum$ResponseType.VIDEO,
                          // );
                        },
                        child: TextRadiusContainer(
                          name: name,
                          credits: 40,
                          text: 'Video Reply from',
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      GestureDetector(
                        onTap: () {
                          debugPrint('Audio Reply');
                          // vm.setResponseTypeAndSendMessage(
                          //   context,
                          //   Enum$ResponseType.AUDIO,
                          // );
                        },
                        child: TextRadiusContainer(
                          name: name,
                          credits: 20,
                          text: 'Audio Reply from',
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      GestureDetector(
                        onTap: () {
                          debugPrint('Text Reply');
                          vm.setResponseTypeAndSendMessage(
                            context,
                            Enum$ResponseType.TEXT,
                          );
                        },
                        child: TextRadiusContainer(
                          name: name,
                          credits: 0,
                          text: 'Text Reply from',
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 15),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 22,
                    ),
                    height: 160,
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SvgPicture.asset(
                          ImageConst.whiteDotIcon,
                          width: 10,
                          height: 10,
                        ),
                        SvgPicture.asset(
                          ImageConst.whiteDotIcon,
                          width: 10,
                          height: 10,
                        ),
                        SvgPicture.asset(
                          ImageConst.whiteDotIcon,
                          width: 10,
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TextRadiusContainer extends ConsumerWidget {
  const TextRadiusContainer({
    required this.name,
    required this.credits,
    required this.text,
    super.key,
  });
  final String name;
  final int credits;
  final String text;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.white, // White border
          width: 0.5, // Thickness of border
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(
            20,
          ),
          topRight: Radius.circular(
            20,
          ),
          bottomLeft: Radius.circular(
            20,
          ),
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            ImageConst.stars,
            width: 20,
            height: 20,
          ),
          const SizedBox(
            width: 8,
          ),
          Text(
            credits.toString(),
            style: GoogleFonts.urbanist(
              color: ColorConst.fontAppColor,
              fontWeight: FontWeight.w700,
              fontSize: 16,
              height: 0.4,
            ),
          ),
          const SizedBox(
            width: 8,
          ),
          Text(
            '$text $name',
            style: GoogleFonts.urbanist(
              color: Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 14,
              letterSpacing: 0.28,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }
}
