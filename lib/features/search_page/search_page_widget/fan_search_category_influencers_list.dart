import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/utils/url_validator.dart';
import 'package:flutter_avatar_connex/widgets/gradient_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class FanSearchCategoryWiseInfluencersList extends ConsumerWidget {
  const FanSearchCategoryWiseInfluencersList({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(searchPageViewModelProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            viewModel.selectedCategoryDisplayName!,
            gradient: const LinearGradient(
              colors: [
                ColorConst.gradientColor1,
                ColorConst.gradientColor2,
              ],
            ),
            style: GoogleFonts.urbanist(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 32,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          if (viewModel.influencersListResponse == null ||
              viewModel.influencersListResponse!.data!.getInfluencers!.isEmpty)
            Center(
              child: Text(
                LocalizationService.translate(
                  'no_influencers_found',
                ),
                style: size18W700(
                  textColor: Colors.white,
                ),
              ),
            )
          else
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.65,
              ),
              itemCount: viewModel
                      .influencersListResponse?.data?.getInfluencers?.length ??
                  0,
              itemBuilder: (context, index) {
                if (viewModel.selectedCategoryDisplayName! == 'ALL') {}
                final listData = viewModel
                    .influencersListResponse?.data?.getInfluencers?[index];
                return GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    context.push(
                      RoutePath.creatorsInfoPage,
                      extra: listData,
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                GradientBorderAvatar(
                                  imageUrl: listData?.user?.profileImagePath ??
                                      viewModel.popularList[0].image,
                                ), // Custom avatar widget
                                const SizedBox(
                                  width: 5,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        listData?.displayName ?? '',
                                        style: size14W700(
                                          textColor: Colors.white,
                                          lineHeight: 1.28,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        listData?.username ?? '',
                                        style: size14W500(
                                          lineHeight: 1.28,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: listData!.imageAssets != null &&
                                        listData.imageAssets!.isNotEmpty &&
                                        isValidImageUrl(
                                          listData.imageAssets?[0].imageUrl,
                                        )
                                    ? CachedNetworkImage(
                                        fit: BoxFit.cover,
                                        imageUrl:
                                            listData.imageAssets?[0].imageUrl ??
                                                '',
                                        progressIndicatorBuilder:
                                            (context, url, downloadProgress) =>
                                                Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 1,
                                            value: downloadProgress.progress,
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            const Center(
                                          child: Icon(
                                            Icons.image_not_supported,
                                            color: Colors.white,
                                          ),
                                        ),
                                      )
                                    : Image.asset(
                                        semanticLabel:
                                            LocalizationService.translate(
                                          'popular_now_user_image',
                                        ),
                                        ImageConst.demoImage1Logo,
                                        fit: BoxFit.fill,
                                        width: double.infinity,
                                      ),
                              ),
                            ),
                            if (listData.isLiked ?? false)
                              const Positioned(
                                right: 8,
                                top: 8,
                                child: Icon(
                                  Icons.favorite,
                                  color: ColorConst.gradientColor1,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
