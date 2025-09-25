import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class TopResultList extends ConsumerWidget {
  const TopResultList({
    required this.filteredList,
    super.key,
  });
  final List<MockDataList> filteredList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(searchPageViewModelProvider.notifier);
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                  ImageConst.topresultLogo,
                  semanticsLabel:
                      LocalizationService.translate('top_result_text_logo'),
                ),
                GestureDetector(
                  
                  onTap: () {
                    viewModel.changePageIndex(1);
                  },
                  behavior: HitTestBehavior.translucent,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      LocalizationService.translate('see_all'),
                      semanticsLabel: LocalizationService.translate('see_all'),
                      style: size14W700(
                        textColor: Colors.white,
                        lineHeight: 1.28,
                      ),
                    ),
                  ),
                ),
              ],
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
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                  ImageConst.popularCreatorsLogo,
                  semanticsLabel: LocalizationService.translate(
                    'popular_creators_text_logo',
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    viewModel.changePageIndex(1);
                  },
                  behavior: HitTestBehavior.translucent,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      'See All',
                      semanticsLabel: LocalizationService.translate('see_all'),
                      style: size14W700(
                        textColor: Colors.white,
                        lineHeight: 1.28,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 500,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const GradientBorderAvatar(
                            imageUrl: ImageConst.ruby,
                          ), // Custom avatar widget
                          const SizedBox(
                            width: 8,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ruby Collins',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.28,
                                ),
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              Text(
                                '@rubycollins',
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
                          semanticsLabel: LocalizationService.translate(
                            'more_option_icon',
                          ),
                          ImageConst.moreHorizIcon,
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
                        ImageConst.ruby,
                        fit: BoxFit.fill,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
