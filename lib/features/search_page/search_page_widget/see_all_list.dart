import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SeeAllList extends ConsumerWidget {
  const SeeAllList({
    required this.filteredList,
    super.key,
  });
  final List<MockDataList> filteredList;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 20,
        ),
        SvgPicture.asset(
          semanticsLabel: LocalizationService.translate(
            'all_result_text_logo',
          ),
          ImageConst.allResultsLogo,
        ),
        const SizedBox(
          height: 20,
        ),
        ListView.builder(
          itemCount: filteredList.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Container(
              height: 100,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.only(top: 10),
              decoration: const BoxDecoration(
                color: ColorConst.cardBgColor,
              ),
              child: Row(
                children: [
                  GradientBorderAvatar(
                    height: 60,
                    width: 60,
                    imageUrl: filteredList[index].image,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    children: [
                      Text(
                        filteredList[index].name ?? '',
                        style: size14W700(
                          textColor: Colors.white,
                          lineHeight: 1.28,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        filteredList[index].name1 ?? '',
                        style: size14W500(
                          textColor: Colors.white.withValues(alpha: 0.5),
                          lineHeight: 1.28,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
