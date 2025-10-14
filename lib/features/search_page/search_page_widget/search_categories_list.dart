import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchCategoriesList extends ConsumerWidget {
  const SearchCategoriesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(searchPageViewModelProvider);
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      clipBehavior: Clip.none,
      scrollDirection: Axis.horizontal,
      // itemCount: vm.categoryList?.getCategories?.length ?? 0,
      itemCount: vm.filterCategoryList?.length ?? 0,
      itemBuilder: (context, index) {
        // final listData = vm.categoryList?.getCategories?[index];
        final listData = vm.filterCategoryList?[index];
        return Semantics(
          label: LocalizationService.translate(
            'categories_icon',
          ),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              gradient: vm.selectedCategoryIndex == index
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF9557F1),
                        Color(0xFFFFFFFF),
                      ],
                    )
                  : null,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                ref
                    .read(searchPageViewModelProvider.notifier)
                    .changeCategoryIndex(
                      index,
                      listData?.name ?? '',
                      listData?.displayName ?? '',
                    );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: vm.selectedCategoryIndex == index
                      ? ColorConst.btnBgColor
                      : Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    if (index != 0 && listData?.base64Icon != null)
                      Image.memory(
                        base64Decode(listData!.base64Icon!),
                      ),
                    // if (index == 1)
                    //   const Padding(
                    //     padding: EdgeInsets.only(right: 10),
                    //     child: Icon(
                    //       Icons.favorite,
                    //       color: ColorConst.gradientColor1,
                    //     ),
                    //   ),
                    if (index != 0 && listData?.base64Icon != null)
                      const SizedBox(width: 10),
                    Text(
                      (listData?.displayName ?? '').toUpperCase(),
                      style: size12W900(
                        textColor: Colors.white,
                        lineHeight: 1.33,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
