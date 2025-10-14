import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_widget/fan_search_category_influencers_list.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_widget/my_favorite_search_list.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_widget/popular_influencer_list.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_widget/search_categories_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/shimmer_effect/influencers_list_shimmer.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SearchPage extends ConsumerWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(searchPageViewModelProvider.notifier);
    final state = ref.watch(searchPageViewModelProvider);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ColorConst.appBgColor,
      body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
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
                  padding: const EdgeInsets.all(2),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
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
                        if (value.isEmpty) {}
                        viewModel.submitSearch(
                          isSubmitted: value.isNotEmpty,
                        );
                        FocusScope.of(context).unfocus();
                        // context.push(RoutePath.searchPage2);
                      },
                      textAlignVertical: TextAlignVertical.center,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: LocalizationService.translate('search'),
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
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SvgPicture.asset(
                      ImageConst.topicLogo,
                      semanticsLabel:
                          LocalizationService.translate('topic_text_logo'),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const SizedBox(
                    height: 45,
                    child: SearchCategoriesList(),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  if (state.isPopularLoading == true)
                    const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      child: InfluencersListShimmer(),
                    )
                  else
                    state.selectedCategoryDisplayName == 'ALL'
                        ? const PopularInfluencerList()
                        : const FanSearchCategoryWiseInfluencersList(),
                  // : state.selectedCategoryIndex == 1
                  //     ? const MyFavoriteSearchList()
                  //     : const FanSearchCategoryWiseInfluencersList(),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

    // ✅ Filtering based on search text
    // final filteredList = favoriteList.where((item) {
    //   final lowerQuery = state.searchText.toLowerCase();
    //   final nameMatch = item.name?.toLowerCase().contains(lowerQuery)
    // ?? false;
    //   final name1Match =
    //       item.name1?.toLowerCase().contains(lowerQuery) ?? false;
    //   return nameMatch || name1Match;
    // }).toList();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   ref.read(searchPageViewModelProvider.notifier)
    // .initPopularInfluencers();
    // });
