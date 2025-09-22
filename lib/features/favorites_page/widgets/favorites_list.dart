import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/favorites_page/fan_favrite_viewmodel.dart';
import 'package:flutter_avatar_connex/features/provider/token_version_provider.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/models/fan_favourite_influencer/fan_favourite_Influencers.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesList extends ConsumerWidget {
  const FavoritesList({
    required this.favoriteInfluencers,
    super.key,
  });
  final List<MyFavoritesInfluencer> favoriteInfluencers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return favoriteInfluencers.isEmpty
        ? Center(
            child: Text(
              'No liked influencers found',
              style: size18W700(
                textColor: Colors.white,
              ),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            itemCount: favoriteInfluencers.length,
            itemBuilder: (context, index) {
              final listData = favoriteInfluencers[index];
              return GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  // context.push(
                  //   RoutePath.subscriptionUserDetailsPage,
                  //   extra: favoritesList[index],
                  // );
                },
                child: Container(
                  height: 100,
                  padding: const EdgeInsets.all(15),
                  margin: const EdgeInsets.only(top: 10),
                  decoration: const BoxDecoration(
                    color: ColorConst.cardBgColor,
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        8,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GradientBorderAvatar(
                            height: 60,
                            width: 60,
                            imageUrl: listData.displayImage ??
                                ImageConst.demoImage1Logo,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${listData.firstName} ${listData.lastName}',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.28,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                '@${favoriteInfluencers[index].username ?? ''}',
                                style: size14W500(
                                  textColor: ColorConst.fontAppColor,
                                  lineHeight: 1.28,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          // SvgPicture.asset(
                          //   semanticsLabel: LocalizationService.translate(
                          //     'favorite_icon',
                          //   ),
                          //   ImageConst.favoriteLogo,
                          // ),
                          LikeHeartButton(
                            id: favoriteInfluencers[index]
                                .id
                                .toString(), // or userId / ciamUserId
                            initialIsLiked: true,
                            iconColor: ColorConst.gradientColor1,
                            tooltip: LocalizationService.translate(
                              'favorite_heart_icon',
                            ),
                            onToggle: (isNowLiked) {
                              ref
                                  .read(fanFavriteViewModelProvider.notifier)
                                  .fanFavUnFavApiCall(
                                    context,
                                    listData.id.toString(),
                                    isLiked: true,
                                  );
                            },
                          ),

                          const Icon(
                            Icons.arrow_forward_ios_outlined,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
  }
}

class LikeHeartButton extends ConsumerWidget {
  const LikeHeartButton({
    required this.id, // unique key per influencer/item
    required this.initialIsLiked, // e.g., listData.isLiked ?? false
    super.key,
    this.onToggle, // optional: call your API here
    this.tooltip,
    this.iconColor,
  });

  final String id;
  final bool initialIsLiked;
  final ValueChanged<bool>? onToggle;
  final String? tooltip;
  final Color? iconColor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liked = ref.watch(likeStateProvider(id)) ?? initialIsLiked;
    final tick = ref.watch(likeBounceTickProvider(id)); // triggers animation

    void toggle() {
      // Update state
      ref.read(likeStateProvider(id).notifier).state = !liked;
      // Nudge the animation
      ref.read(likeBounceTickProvider(id).notifier).state = tick + 1;
      // Callback to hit your backend if needed
      onToggle?.call(!liked);
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      switchInCurve: Curves.elasticOut,
      switchOutCurve: Curves.elasticIn,
      transitionBuilder: (child, animation) {
        // Bounce pop-in
        return ScaleTransition(scale: animation, child: child);
      },
      // Key matters: change when state OR tick changes to replay the animation
      child: _HeartShell(
        key: ValueKey('heart-$id-$liked-$tick'),
        liked: liked,
        onPressed: toggle,
        tooltip: tooltip,
        iconColor: iconColor,
      ),
    );
  }
}

class _HeartShell extends StatelessWidget {
  const _HeartShell({
    required this.liked,
    required this.onPressed,
    super.key,
    this.tooltip,
    this.iconColor,
  });

  final bool liked;
  final VoidCallback onPressed;
  final String? tooltip;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      // `withValues` is experimental; use withOpacity for safety
      highlightColor: Colors.white.withValues(
        alpha: 0.1,
      ),
      tooltip: tooltip ?? 'Favorite',
      onPressed: onPressed,
      icon: Icon(
        liked ? Icons.favorite : Icons.favorite_border_outlined,
        color: iconColor ?? Colors.pink, // or ColorConst.gradientColor1
      ),
    );
  }
}
