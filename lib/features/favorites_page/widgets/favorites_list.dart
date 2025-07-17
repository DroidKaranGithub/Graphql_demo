import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class FavoritesList extends ConsumerWidget {
  const FavoritesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesList = <MockDataList>[
      MockDataList(
        image: ImageConst.ruby,
        name: 'Ruby Collins',
        name1: '@rubycollins',
        price: r'$2.99/mo',
      ),
      MockDataList(
        image: ImageConst.brianne,
        name: 'Brianne Thomas',
        name1: '@briannethomas',
        price: r'$3.99/mo',
      ),
      MockDataList(
        image: ImageConst.rory,
        name: 'Rory Singer',
        name1: '@rorysinger',
        price: r'$1.99/mo',
      ),
    ];
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        itemCount: favoritesList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              context.push(
                RoutePath.subscriptionUserDetailsPage,
                extra: favoritesList[index],
              );
            },
            child: Container(
              height: 100,
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.only(top: 10),
              decoration: const BoxDecoration(
                color: ColorConst.cardBgColor,
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    8,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GradientBorderAvatar(
                        height: 60,
                        width: 60,
                        imageUrl: favoritesList[index].image ?? '',
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            favoritesList[index].name ?? '',
                            style: size14W700(
                              textColor: Colors.white,
                              lineHeight: 1.28,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            favoritesList[index].name1 ?? '',
                            style: size14W500(
                              textColor: ColorConst.fontAppColor,
                              lineHeight: 1.28,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                        'favorite_icon',
                      ),
                        ImageConst.favoriteLogo,
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      const Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
