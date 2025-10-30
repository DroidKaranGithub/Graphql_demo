import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubscribeChatAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const SubscribeChatAppBar({
    required this.listData,
    super.key,
  });
  final Query$GetInfluencers$getInfluencers listData;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBar(
      backgroundColor: Colors.transparent,
      centerTitle: false,
      leading: IconButton(
        tooltip: LocalizationService.translate('back_arrow'),
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          ref.read(subscribeChatViewModelProvider.notifier).isTextExpanded(
                isExpanded: false,
              );
          Navigator.pop(context);
        },
      ),
      actions: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            debugPrint('Subscribe tapped ${listData.user?.id ?? ''}');
            ref
                .read(subscribeChatViewModelProvider.notifier)
                .fetchInfluencerSubscriptionPlans(
                  context,
                  listData,
                );
          },
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              semanticsLabel: LocalizationService.translate('subscribe'),
              LocalizationService.translate('subscribe'),
              style: size14W700(
                letterSpacing: 0.2,
                textColor: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
