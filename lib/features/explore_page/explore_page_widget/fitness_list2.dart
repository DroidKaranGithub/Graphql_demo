import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class FitnessList2 extends ConsumerWidget {
  const FitnessList2({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fitnessData = <MockDataList>[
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
      MockDataList(
        image: ImageConst.kylie,
        name: 'Kylie Ross',
        name1: '@kylieross',
      ),
      MockDataList(
        image: ImageConst.brianne,
        name: 'Brianne',
        name1: '@brianne',
      ),
      MockDataList(
        image: ImageConst.ruby,
        name: 'Abigail Smith',
        name1: '@abigailsmith',
      ),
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
      itemCount: fitnessData.length,
      itemBuilder: (context, index) {
        return Column(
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
                      'fitness_list_user_image',
                    ),
                  fitnessData[index].image!,
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
