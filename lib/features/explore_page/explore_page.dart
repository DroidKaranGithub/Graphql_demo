import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_widget/categories_list.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_widget/fan_dashboard_category_influencers_list.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_widget/fan_dashboard_influencers_list.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_widget/my_favorite_list.dart';
import 'package:flutter_avatar_connex/shimmer_effect/categories_list_shimmer.dart';
import 'package:flutter_avatar_connex/shimmer_effect/influencers_list_shimmer.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExplorePage extends ConsumerWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(explorePageViewModelProvider);
    debugPrint('ExplorePage build called -> ${vm.isCategoryListLoading}');
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 45,
                child: vm.isCategoryListLoading == true
                    ? const CategoriesListShimmer()
                    : const CategoriesList(),
              ),
              const SizedBox(
                height: 15,
              ),
              if (vm.isInfluencersListLoading == true)
                const InfluencersListShimmer()
              else
                vm.selectedCategoryDisplayName == 'ALL'
                    ? const FanDashboardInfluencersList()
                    : vm.selectedCategoryIndex == 1
                        ? const MyFavoriteList()
                        : const FanDashboardCategoryWiseInfluencersList(),
              if(!vm.isInfluencersListLoading && vm.)
              // if (vm.isInfluencersListLoading == true)
              //   const SizedBox(
              //     height: 24,
              //     width: 24,
              //     child: CircularProgressIndicator(strokeWidth: 2),
              //   )
              // else
              //   const FanDashboardInfluencersList(),
              // if (vm.selectedCategoryIndex == 1)
              //   Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       const SizedBox(
              //         height: 20,
              //       ),
              //       SizedBox(
              //         height: 45,
              //         child: vm.isCategoryListLoading == true
              //             ? const Center(
              //                 child: SizedBox(
              //                   height: 24,
              //                   width: 24,
              //                   child:
              //                       CircularProgressIndicator(
              //strokeWidth: 2,),
              //                 ),
              //               )
              //             : const CategoriesList(),
              //       ),
              //       const SizedBox(
              //         height: 40,
              //       ),
              //       SvgPicture.asset(
              //         ImageConst.myFavoritesLogo,
              //         semanticsLabel: LocalizationService.translate(
              //           'my_favorites_logo',
              //         ),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       const MyFavoriteList(),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //     ],
              //   )
              // else if (vm.selectedCategoryIndex == 2)
              //   Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       const SizedBox(
              //         height: 20,
              //       ),
              //       SizedBox(
              //         height: 45,
              //         child: vm.isCategoryListLoading == true
              //             ? const Center(
              //                 child: SizedBox(
              //                   height: 24,
              //                   width: 24,
              //                   child:
              //                       CircularProgressIndicator(
              //strokeWidth: 2,),
              //                 ),
              //               )
              //             : const CategoriesList(),
              //       ),
              //       const SizedBox(
              //         height: 40,
              //       ),
              //       SvgPicture.asset(
              //         ImageConst.fitnessLogo,
              //         semanticsLabel:
              //             LocalizationService.translate('fitness_logo'),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       const FitnessList2(),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //     ],
              //   )
              // else
              //   Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       const SizedBox(
              //         height: 20,
              //       ),
              //      SizedBox(
              //         height: 45,
              //         child: vm.isCategoryListLoading == true
              //             ? const Center(
              //                 child: SizedBox(
              //                   height: 24,
              //                   width: 24,
              //                   child:
              //                       CircularProgressIndicator(
              //strokeWidth: 2,),
              //                 ),
              //               )
              //             : const CategoriesList(),
              //       ),
              //       const SizedBox(
              //         height: 40,
              //       ),
              //       SvgPicture.asset(
              //         ImageConst.popularNowLogo,
              //         semanticsLabel:
              //             LocalizationService.translate('popular_logo'),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       const PopularNowList(),
              //       const SizedBox(
              //         height: 40,
              //       ),
              //       SvgPicture.asset(
              //         ImageConst.lifestyleLogo,
              //         semanticsLabel:
              //             LocalizationService.translate('lifestyle_logo'),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       const LifeStyleItem(),
              //       const SizedBox(
              //         height: 40,
              //       ),
              //       SvgPicture.asset(
              //         ImageConst.fitnessLogo,
              //         semanticsLabel:
              //             LocalizationService.translate('fitness_logo'),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       const SizedBox(
              //         height: 350,
              //         child: FitnessList(),
              //       ),
              //       const SizedBox(
              //         height: 40,
              //       ),
              //       SvgPicture.asset(
              //         ImageConst.homeLogo,
              //         semanticsLabel:
              //             LocalizationService.translate('home_text_logo'),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       const HomeItemWidget(),
              //       const SizedBox(
              //         height: 40,
              //       ),
              //       SvgPicture.asset(
              //         ImageConst.musicLogo,
              //         semanticsLabel:
              //             LocalizationService.translate('music_text_logo'),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //       const SizedBox(
              //         height: 350,
              //         child: MusicList(),
              //       ),
              //       const SizedBox(
              //         height: 30,
              //       ),
              //     ],
              //   ),
            ],
          ),
        ),
      ),
    );
  }
}
