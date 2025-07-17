import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class FitnessList extends ConsumerWidget {
  const FitnessList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fitnessData = <MockDataList>[
      MockDataList(
        image: ImageConst.olivia,
        name: 'Olivia Amato',
        name1: '@peloton',
      ),
      MockDataList(
        image: ImageConst.rory,
        name: 'Rory Singer',
        name1: '@rorysinger',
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
    ];
    return ListView.builder(
      clipBehavior: Clip.none,
      scrollDirection: Axis.horizontal,
      itemCount: fitnessData.length,
      itemBuilder: (context, index) {
        return Container(
          width: MediaQuery.of(context).size.width / 1.8,
          margin: const EdgeInsets.only(
            right: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GradientBorderAvatar(
                        imageUrl: fitnessData[index].image,
                      ), // Custom avatar widget
                      const SizedBox(
                        width: 8,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            fitnessData[index].name!,
                            style: size14W700(
                              textColor: Colors.white,
                              lineHeight: 1.28,
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            fitnessData[index].name1!,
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
                      'fitness_list_user_image',
                    ),
                    fitnessData[index].image!,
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
