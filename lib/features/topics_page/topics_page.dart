import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/topics_page/model/topic_list.dart';
import 'package:flutter_avatar_connex/features/topics_page/topics_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class TopicsPage extends ConsumerWidget {
  const TopicsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(topicsViewModelProvider.notifier);
    final state = ref.watch(topicsViewModelProvider);
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        leading: IconButton(
          tooltip: LocalizationService.translate('back_arrow'),
          onPressed: () {
            context.pop();
          },
          icon: SvgPicture.asset(
            semanticsLabel: LocalizationService.translate('back_arrow'),
            ImageConst.arrowBack,
            height: 22,
            width: 22,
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
        // title: SvgPicture.asset(
        //   ImageConst.appBarLogo,
        // ),
        // actions: [
        //   Padding(
        //     padding: const EdgeInsets.all(8),
        //     child: Text(
        //       'Done',
        //       style: size14W700(
        //         textColor: ColorConst.lineBgColor,
        //         letterSpacing: 0.2,
        //       ),
        //     ),
        //   ),
        // ],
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
              // const SizedBox(
              //   height: 10,
              // ),
              // SvgPicture.asset(ImageConst.topicLogo),
              // const SizedBox(
              //   height: 20,
              // ),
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
              if (state.followingTopics.isEmpty)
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
                  itemCount: state.followingTopics.length,
                  itemBuilder: (context, index) {
                    final item = state.followingTopics[index];
                    return _buildTopicTile(
                      topic: item,
                      actionIcon: Icons.close,
                      onTap: () => vm.removeFromFollowing(item),
                    );
                  },
                ),

              const SizedBox(height: 10),
              Text(
                semanticsLabel: LocalizationService.translate('explore'),
                LocalizationService.translate('explore'),
                style: size14W700(
                  textColor: ColorConst.gradientColor1,
                  lineHeight: 1.29,
                ),
              ),
              const SizedBox(height: 10),

              // Explore List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.exploreTopics.length,
                itemBuilder: (context, index) {
                  final item = state.exploreTopics[index];
                  return _buildTopicTile(
                    topic: item,
                    actionIcon: Icons.add,
                    onTap: () => vm.addToFollowing(item),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopicTile({
    required TopicsData topic,
    required IconData actionIcon,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      decoration: BoxDecoration(
        gradient: topic.isFollowing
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
            color: !topic.isFollowing
                ? Colors.white.withValues(alpha: 0.05)
                : ColorConst.btnBgColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: ListTile(
            leading: SvgPicture.asset(
              semanticsLabel: LocalizationService.translate('topic_text_icon'),
              topic.icons ?? '',
              colorFilter: ColorFilter.mode(
                topic.isFollowing
                    ? ColorConst.gradientColor2
                    : Colors.white.withValues(
                        alpha: 0.5,
                      ),
                BlendMode.srcIn,
              ),
            ),
            title: Text(
              topic.topicName ?? '',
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
