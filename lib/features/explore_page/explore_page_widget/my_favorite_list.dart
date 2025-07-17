import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MyFavoriteList extends ConsumerWidget {
  const MyFavoriteList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteList = <MockDataList>[
      MockDataList(
        image: ImageConst.rory,
        name: 'Rory Singer',
        name1: '@rorysinger',
      ),
      MockDataList(
        image: ImageConst.oliviaDiaz,
        name: 'Olivia Diaz',
        name1: '@oliviadiaz',
      ),
      MockDataList(
        image: ImageConst.chloe,
        name: 'Chloe Brown',
        name1: '@chloebrown',
      ),
      MockDataList(
        image: ImageConst.demoImage1Logo,
        name: 'Jess Williams',
        name1: '@jesswilliams',
      ),
      MockDataList(
        image: ImageConst.monica,
        name: 'Monica Green',
        name1: '@monicareen',
      ),
      MockDataList(
        image: ImageConst.kylie,
        name: 'Kylie Ross',
        name1: '@kylieross',
      ),
      MockDataList(
        image: ImageConst.brianne,
        name: 'Brianne Thomas',
        name1: '@briannethomas',
      ),
      MockDataList(
        image: ImageConst.ruby,
        name: 'Abigail Smith',
        name1: '@abigailsmith',
      ),
      MockDataList(
        image: ImageConst.emma,
        name: 'Emma Jones',
        name1: '@emmajones',
      ),
      MockDataList(
        image: ImageConst.lily1,
        name: 'Lily Martinez',
        name1: '@lilymartinez',
      ),
    ];
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65,
      ),
      itemCount: favoriteList.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            context.push(
              RoutePath.subscribeChat,
              extra: favoriteList[index],
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        GradientBorderAvatar(
                          imageUrl: favoriteList[index].image ?? '',
                        ), // Custom avatar widget
                        const SizedBox(
                          width: 5,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              favoriteList[index].name ?? '',
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.28,
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              favoriteList[index].name1 ?? '',
                              style: size14W500(
                                lineHeight: 1.28,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SvgPicture.asset(
                    ImageConst.moreHorizIcon,
                    semanticsLabel: LocalizationService.translate(
                      'more_option_icon',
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
                      'my_favorites_list_user_image',
                    ),
                    favoriteList[index].image ?? '',
                    fit: BoxFit.fill,
                    width: double.infinity,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
