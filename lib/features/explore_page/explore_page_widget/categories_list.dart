import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoriesList extends ConsumerWidget {
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(explorePageViewModelProvider);

    return ListView.builder(
      clipBehavior: Clip.none,
      scrollDirection: Axis.horizontal,
      itemCount: vm.categoryList?.getCategories.length ?? 1,
      itemBuilder: (context, index) {
       
        final listData = vm.categoryList?.getCategories[index];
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
                    .read(explorePageViewModelProvider.notifier)
                    .changeCategoryIndex(index);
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
                child:
                    // index == 0
                    //     ? Center(
                    //         child: Text(
                    //           'All',
                    //           style: size12W900(
                    //             textColor: Colors.white,
                    //             lineHeight: 1.33,
                    //             letterSpacing: 1.2,
                    //           ),
                    //         ),
                    //       )
                    //     :
                    Row(
                  children: [
                    // if (index != 0)
                    //   SvgPicture.asset(
                    //     categoriesList[index].image ?? '',
                    //     height: 15,
                    //     width: 15,
                    //   ),
                    if (index != 0) const SizedBox(width: 10),
                    if (index == 0)
                      Text(
                        'ALL',
                        style: size12W900(
                          textColor: Colors.white,
                          lineHeight: 1.33,
                          letterSpacing: 1.2,
                        ),
                      )
                    else
                      Text(
                        (listData?.name ?? '').toUpperCase(),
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
