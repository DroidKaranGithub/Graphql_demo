import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_categories_list.graphql.dart';
import 'package:flutter_avatar_connex/features/topics_page/topics_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/shimmer_effect/topics_shimmer.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TopicsPage extends ConsumerWidget {
  const TopicsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(topicsViewModelProvider.notifier);
    final state = ref.watch(topicsViewModelProvider);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          appBar: AppBar(
            backgroundColor: ColorConst.appBgColor,
            leading: IconButton(
              tooltip: LocalizationService.translate('back_arrow'),
              onPressed: () async {
                context.pop();
              },
              icon: Icon(
                semanticLabel: LocalizationService.translate('back_arrow'),
                Icons.arrow_back,
                color: Colors.white,
              ),
            ),
            centerTitle: true,
            title: Text(
              semanticsLabel: LocalizationService.translate('topics'),
              LocalizationService.translate('topics'),
              style: size18W700(
                textColor: Colors.white,
                letterSpacing: 0.2,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20,
                horizontal: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    semanticsLabel: LocalizationService.translate(
                      'personalize_your_experience_featured_creator_categories',
                    ),
                    LocalizationService.translate(
                      'personalize_your_experience_featured_creator_categories',
                    ),
                    style: size14W400(
                      textColor: Colors.white,
                      lineHeight: 1.29,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    semanticsLabel: LocalizationService.translate('following'),
                    LocalizationService.translate('following'),
                    style: size14W700(
                      textColor: ColorConst.gradientColor1,
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  // Following List
                  if (state.isLoading)
                    const TopicShimmerList()
                  else if (state.followingInterest == null ||
                      state.followingInterest!.isEmpty)
                    Text(
                      semanticsLabel: LocalizationService.translate(
                        'no_topics_followed',
                      ),
                      LocalizationService.translate('no_topics_followed'),
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.followingInterest?.length,
                      itemBuilder: (context, index) {
                        final item = state.followingInterest![index];
                        return _buildTopicTile(
                          isFollowed: true,
                          followingTopic: item,
                          actionIcon: Icons.close,
                          onTap: () => vm.removeFromFollowing(item, context),
                        );
                      },
                    ),

                  const SizedBox(height: 5),
                  Text(
                    semanticsLabel: LocalizationService.translate('explore'),
                    LocalizationService.translate('explore'),
                    style: size14W700(
                      textColor: ColorConst.gradientColor1,
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (state.isLoading)
                    const TopicShimmerList()
                  else
                    state.exploreCategories != null &&
                            state.exploreCategories!.isNotEmpty
                        ? ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: state.exploreCategories?.length,
                            itemBuilder: (context, index) {
                              final item = state.exploreCategories![index];
                              return _buildTopicTile(
                                isFollowed: false,
                                exploreTopic: item,
                                actionIcon: Icons.add,
                                onTap: () => vm.addToFollowing(item, context),
                              );
                            },
                          )
                        : const Center(),
                ],
              ),
            ),
          ),
        ),
        if (state.isAddRemoveTopic)
          Container(
            color: Colors.transparent,
            height: double.infinity,
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTopicTile({
    required bool isFollowed,
    required IconData actionIcon,
    required VoidCallback onTap,
    Query$GetCategories$getCategories? exploreTopic,
    Query$Me$me$interests? followingTopic,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      decoration: BoxDecoration(
        gradient: isFollowed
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
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(0.5),
          decoration: BoxDecoration(
            color:
                isFollowed ? ColorConst.btnBgColor : ColorConst.appBarBgColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: ListTile(
            leading: Image.memory(
              base64Decode(
                isFollowed
                    ? followingTopic?.base64Icon ?? ''
                    : exploreTopic?.base64Icon ?? '',
              ),
            ),
            title: Text(
              isFollowed
                  ? followingTopic?.displayName ?? ''
                  : exploreTopic?.displayName ?? '',
              style: size14W700(
                textColor: Colors.white,
              ),
            ),
            trailing: IconButton(
              tooltip: LocalizationService.translate('add_icon'),
              icon: Icon(actionIcon, color: Colors.white),
              onPressed: onTap,
            ),
          ),
        ),
      ),
    );
  }
}
