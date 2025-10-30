import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_viewmodel.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/plan_benefits_text_row.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/slide_subscribe_button.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';

import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SubScribeChatInfo extends ConsumerWidget {
  const SubScribeChatInfo({
    required this.listData,
    super.key,
  });
  final Query$GetInfluencers$getInfluencers listData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(subscribeChatViewModelProvider);
    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              child: Container(
                height: double.infinity,
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const RadialGradient(
                    center: Alignment(0.7, 0.3), // near top-left corner
                    radius: 1,
                    colors: [
                      ColorConst.cardGradient,
                      ColorConst.appBarBgColor,
                    ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Subscribe to \n@${listData.displayName ?? ''}',
                          style: size32W700(
                            textColor: Colors.white,
                          ),
                        ),
                        Text(
                          '\$${vm.influencerSubscriptionPlan?.planAmount?.toStringAsFixed(2) ?? '0.00'} / ${vm.influencerSubscriptionPlan?.planFrequency == 'monthly' ? 'Month' : 'Year'}',
                          style: size32W700(
                            textColor: ColorConst.fontAppColor,
                          ),
                        ),
                      ],
                    ),
                    const PlanBenefitsTextRow(
                      title: 'Save Every Moment',
                      subTitle:
                          '''Every chat with the avatar stays right here. Jump back to any convo whenever you want!''',
                    ),
                    const PlanBenefitsTextRow(
                      title: 'Level Up Your Bond',
                      subTitle:
                          '''The avatar remembers you and gets better over time. Chat more, flow better!''',
                    ),
                    const PlanBenefitsTextRow(
                      title: 'Switch the Look, Set the Scene',
                      subTitle:
                          '''Pick the looks, choose the scene from this creator. Select your perfect vibe for every call or video.''',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            SlideSubscribeButton(
              initialText: LocalizationService.translate('slide_to_subscribe'),
              confirmedText: LocalizationService.translate('chat_now'),
              onConfirm: () {
                // context.push(RoutePath.subscribeChatSuccess);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: Text(
                'Not now',
                style: size18W400(
                  textColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
          ],
        ),
        if (vm.isLoading)
          Container(
              color: Colors.transparent,
              width: double.infinity,
              height: double.infinity,
              child: const Center(
                child: CircularProgressIndicator(
                  color: ColorConst.gradientColor1,
                ),
              ),
            ),
      ],
    );
  }
}
