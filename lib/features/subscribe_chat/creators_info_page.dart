import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/custom_button_with_gradient.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_viewmodel.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/like_heart_button.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/subscribe_chat_app_bar.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/utils/url_validator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreatorsInfoPage extends ConsumerWidget {
  const CreatorsInfoPage({
    required this.listData,
    super.key,
  });
  final Influencer listData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(subscribeChatViewModelProvider);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height,
            width: double.infinity,
            color: ColorConst.cardBgColor,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: listData.imageAssets != null &&
                      listData.imageAssets!.isNotEmpty &&
                      isValidImageUrl(
                        listData.imageAssets![0].imageUrl,
                      )
                  ? CachedNetworkImage(
                      fit: BoxFit.cover,
                      imageUrl: listData.imageAssets![0].imageUrl ??
                          ImageConst.demoImage1Logo,
                      progressIndicatorBuilder:
                          (context, url, downloadProgress) => Center(
                        child: SizedBox(
                          height: 15,
                          width: 15,
                          child: CircularProgressIndicator(
                            strokeWidth: 1,
                            value: downloadProgress.progress,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => const Icon(
                        Icons.image_not_supported,
                        color: Colors.white,
                      ),
                    )
                  : Image.asset(
                      ImageConst.demoImage1Logo,
                      fit: BoxFit.cover,
                    ),
            ),
          ),
          Container(
            height: MediaQuery.sizeOf(context).height,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                stops: [0.0, 0.5, 1.0],
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  ColorConst.appBgColor,
                ],
              ),
            ),
          ),
          SubscribeChatAppBar(
            listData: listData,
          ),
          Positioned(
            bottom: 30,
            right: 15,
            left: 15,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GradientBorderAvatar(
                      imageUrl: listData.user?.profileImagePath ??
                          ImageConst.demoImage1Logo,
                      height: 80,
                      width: 80,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      listData.displayName ?? '',
                      style: size32W700(
                        textColor: Colors.white,
                      ),
                    ),
                    // CircleAvatar(
                    //   backgroundColor: Colors.white12,
                    //   child: IconButton(
                    //     highlightColor: Colors.white24,
                    //     tooltip: LocalizationService.translate(
                    //       'favorite_heart_icon',
                    //     ),
                    //     onPressed: () {},
                    //     icon: Icon(
                    //       listData.isLiked ?? false
                    //           ? Icons.favorite
                    //           : Icons.favorite_border_outlined,
                    //       color: ColorConst.gradientColor1,
                    //     ),
                    //   ),
                    // ),
                    LikeHeartButton(
                      id: listData.id.toString(), // or userId / ciamUserId
                      initialIsLiked: listData.isLiked ?? false,
                      iconColor: ColorConst.gradientColor1,
                      tooltip:
                          LocalizationService.translate('favorite_heart_icon'),
                      onToggle: (isNowLiked) {
                        ref
                            .read(subscribeChatViewModelProvider.notifier)
                            .fanFavUnFavApiCall(
                              context,
                              listData.id.toString(),
                              isLiked: listData.isLiked ?? false,
                            );
                        // Optional: call your like/unlike API here
                        // ref.read(yourViewModelProvider.notifier)
                        //.toggleLike(listData, isNowLiked);
                      },
                    ),
                  ],
                ),
                Text(
                  listData.username ?? '',
                  style: size32W700(
                    textColor: ColorConst.gradientColor1,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  listData.bio ?? '',
//                       '''
// Just a Soal creator trying to show off my life at home in beautiful
// Los Angeles!🪴✨''',
                  style: size14W400(
                    textColor: Colors.white,
                    lineHeight: 1.28,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                CustomButtonWithGradient(
                  onPressed: () {
                    ref
                        .read(subscribeChatViewModelProvider.notifier)
                        .changePage(isChanged: true);
                  },
                  text: LocalizationService.translate('chat_now'),
                  useGradient: true,
                  margin: 0,
                ),
              ],
            ),
          ),
          if (vm.isLoading)
            const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
        ],
      ),
    );
  }
}
