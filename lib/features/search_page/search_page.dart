import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_widget/popular_now_list.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_widget/topic_list.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SearchPage extends ConsumerWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(searchPageViewModelProvider.notifier);
    final state = ref.watch(searchPageViewModelProvider);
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

    // ✅ Filtering based on search text
    final filteredList = favoriteList.where((item) {
      final lowerQuery = state.searchText.toLowerCase();
      final nameMatch = item.name?.toLowerCase().contains(lowerQuery) ?? false;
      final name1Match =
          item.name1?.toLowerCase().contains(lowerQuery) ?? false;
      return nameMatch || name1Match;
    }).toList();

    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF9557F1),
                    Color(0xFFFFFFFF),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(2), // Border thickness
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black, // Inner background color
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  focusNode: viewModel.searchFocusNode,
                  controller: viewModel.searchController,
                  textInputAction: TextInputAction.done,
                  onTap: () {
                    viewModel.updateSearchFieldFocus(isFocused: true);
                  },
                  onChanged: (value) {
                    viewModel.onSearchTextChanged();
                  },
                  onSubmitted: (value) {
                    // viewModel.submitSearch();
                    context.push(RoutePath.searchPage2);
                  },
                  textAlignVertical: TextAlignVertical.center,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: 'Search',
                    hintStyle: size14W400(
                      textColor: Colors.white.withValues(alpha: 0.5),
                      lineHeight: 1.29,
                      letterSpacing: 0.28,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    suffixIcon: state.searchFieldFocus
                        ? GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: viewModel.clearSearchFocus,
                            child: Icon(
                              Icons.cancel_rounded,
                              color: Colors.white.withValues(
                                alpha: 0.5,
                              ),
                            ),
                          )
                        : null,
                  ),
                ),
              ),
            ),
            if (filteredList.isEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  SvgPicture.asset(ImageConst.noResultFound),
                ],
              )
            // else if (state.searchFieldFocus)
            //   Column(
            //     children: [
            //       SizedBox(
            //         height: 300,
            //         child: ListView.builder(
            //           itemCount:
            //               filteredList.length < 3 ? filteredList.length : 3,
            //           shrinkWrap: true,
            //           physics: const NeverScrollableScrollPhysics(),
            //           itemBuilder: (context, index) {
            //             return Container(
            //               height: 100,
            //               padding: const EdgeInsets.all(20),
            //               margin: const EdgeInsets.only(top: 10),
            //               decoration: const BoxDecoration(
            //                 color: ColorConst.cardBgColor,
            //               ),
            //               child: Row(
            //                 children: [
            //                   GradientBorderAvatar(
            //                     height: 60,
            //                     width: 60,
            //                     imageUrl: filteredList[index].image,
            //                   ),
            //                   const SizedBox(
            //                     width: 10,
            //                   ),
            //                   Column(
            //                     children: [
            //                       Text(
            //                         filteredList[index].name ?? '',
            //                         style: size14W700(
            //                           textColor: Colors.white,
            //                           lineHeight: 1.28,
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 5,
            //                       ),
            //                       Text(
            //                         filteredList[index].name1 ?? '',
            //                         style: size14W500(
            //                           textColor: Colors.white.withValues(
            //                             alpha: 0.5,
            //                           ),
            //                           lineHeight: 1.28,
            //                         ),
            //                       ),
            //                     ],
            //                   ),
            //                 ],
            //               ),
            //             );
            //           },
            //         ),
            //       ),
            //     ],
            //   )
            else if (state.isSubmitted)
              Column(
                children: [
                  const SizedBox(
                    height: 15,
                  ),
                  Flexible(
                    child: SizedBox(
                      // height: MediaQuery.sizeOf(context).height / 3,
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SvgPicture.asset(ImageConst.topresultLogo),
                              GestureDetector(
                                onTap: () {},
                                behavior: HitTestBehavior.translucent,
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    'See All',
                                    style: size14W700(
                                      textColor: Colors.white,
                                      lineHeight: 1.28,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Flexible(
                            child: ListView.builder(
                              itemCount: filteredList.length,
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
                                              textColor: Colors.white
                                                  .withValues(alpha: 0.5),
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
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height / 3,
                    width: double.infinity,
                    child: Column(
                      children: [
                        SvgPicture.asset(ImageConst.popularCreatorsLogo),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              )
            else
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      SvgPicture.asset(ImageConst.topicLogo),
                      const SizedBox(
                        height: 30,
                      ),
                      const SizedBox(
                        height: 45,
                        child: TopicsList(),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      SvgPicture.asset(ImageConst.popularNowLogo),
                      const SizedBox(
                        height: 30,
                      ),
                      const PopularNowList(),
                      const SizedBox(
                        height: 40,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
