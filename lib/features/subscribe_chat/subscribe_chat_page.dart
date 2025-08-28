import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_widget/subscribe_chat_info.dart';
import 'package:flutter_avatar_connex/models/get_influencer_subscription_plans/get_influencer_subscription_plans.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SubscribeChatPage extends ConsumerWidget {
  const SubscribeChatPage({
    required this.listData,
    super.key,
  });
  final Influencer listData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final vm = ref.watch(subscribeChatViewModelProvider);
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        title: SvgPicture.asset(
          ImageConst.newAppBarIconLogo,
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.pop();
            },
            icon: const Icon(
              Icons.close,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SubScribeChatInfo(
        listData: listData,
      ),
    );
  }
}

class SubscribeArgs {
  const SubscribeArgs({required this.listData, required this.plans});
  final Influencer listData;
  final List<InfluencerSubscriptionPlan> plans;
}
