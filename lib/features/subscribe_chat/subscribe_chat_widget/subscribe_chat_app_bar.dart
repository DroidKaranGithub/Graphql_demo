import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubscribeChatAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const SubscribeChatAppBar({
   required this.listData,
    super.key,
  });
  final Influencer listData;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBar(
      backgroundColor: ColorConst.lineBgColor,
      title: Row(
        children: [
           GradientBorderAvatar(
            imageUrl: listData.profilePicture ?? '',
           ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                   listData.displayName ?? '',
                    style: size14W700(
                      textColor: Colors.white,
                      lineHeight: 1.28,
                    ),
                  ),
                  const SizedBox(
                    width: 3,
                  ),
                  Icon(
                    Icons.arrow_forward_ios_sharp,
                    color: Colors.white.withValues(alpha: 0.5),
                    size: 12,
                  ),
                ],
              ),
              const SizedBox(
                height: 4,
              ),
              Text(
                listData.username ?? '',
                style: size14W500(
                  textColor: Colors.white.withValues(alpha: 0.5),
                  lineHeight: 1.28,
                ),
              ),
            ],
          ),
        ],
      ),
      centerTitle: false,
      leading: IconButton(
        tooltip: LocalizationService.translate('back_arrow'),
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      actions: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            ref
                .read(subscribeChatViewModelProvider.notifier)
                .changePage(isChanged: true);
          },
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              semanticsLabel: LocalizationService.translate('subscribe'),
              LocalizationService.translate('subscribe'),
              style: size14W700(
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
