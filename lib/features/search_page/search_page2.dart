import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/custom_appbar.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchPage2 extends ConsumerWidget {
  const SearchPage2({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(searchPageViewModelProvider.notifier);
    final state = ref.watch(searchPageViewModelProvider);
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: const CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Row(
              children: [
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
                        // context.push(RoutePath.searchPage2);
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}
