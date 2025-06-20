import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MyAvatarsWidget extends ConsumerWidget {
  const MyAvatarsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final demoList = [
      'Ruby’s Lazy Saturday',
      'Ruby’s Apartment',
      'Ruby’s Night Out',
    ];
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: ColorConst.cardBgColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Avatars',
                style: size14W700(
                  textColor: Colors.white,
                  lineHeight: 1.29,
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  context.push(RoutePath.myAvatarsPage);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  child: Text(
                    'View All',
                    style: size14W700(
                      textColor: ColorConst.labelColor,
                      lineHeight: 1.29,
                      letterSpacing: 0.28,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: demoList.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            demoList[index],
                            style: size14W400(
                              textColor: Colors.white,
                              lineHeight: 1.29,
                              letterSpacing: 0.28,
                            ),
                          ),
                          Text(
                            'October 6, 2024',
                            style: size10W400(
                              textColor: Colors.white.withValues(
                                alpha: 0.5,
                              ),
                              lineHeight: 1.6,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: ColorConst.cardBgColor,
                        child: SvgPicture.asset(
                          index == 0
                              ? ImageConst.greenDotLogo
                              : index == 1
                                  ? ImageConst.yellowDotLogo
                                  : ImageConst.redDotLogo,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Divider(
                    color: ColorConst.lineBgColor,
                    height: 2,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
