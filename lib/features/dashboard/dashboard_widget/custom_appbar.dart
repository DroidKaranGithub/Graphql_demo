import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/provider/notification_read_status_provider.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/credit_balance_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const CustomAppBar({
    this.canNavigate,
    super.key,
  });
  final bool? canNavigate;
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);
    debugPrint('USER PROVIDER -> ${user?.profileImagePath}');
    final isUnread = ref.watch(notificationReadStatusProvider);
    debugPrint('Unread? $isUnread');
    return AppBar(
      backgroundColor: ColorConst.appBgColor, // Dark background
      elevation: 0,
      titleSpacing: 0,
      leading: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          if (canNavigate != null) {
            context.push(RoutePath.accountMenuPage);
            // context.push(RoutePath.signUpNewPage);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: GradientBorderAvatar(
            imageUrl: user?.profileImagePath,
          ), // Custom avatar widget
        ),
      ),
      centerTitle: true,
      title: SvgPicture.asset(
        ImageConst.newIvatarIcons,
        semanticsLabel: LocalizationService.translate('i_vatar_logo'),
      ),
      actions: [
        Row(
          children: [
            GestureDetector(
              onTap: () {
                context.push(RoutePath.myCreditPage);
              },
              behavior: HitTestBehavior.translucent,
              child: Row(
                children: [
                  SvgPicture.asset(
                    ImageConst.stars,
                    height: 20,
                    semanticsLabel:
                        LocalizationService.translate('credits_icon'),
                  ),
                  const SizedBox(width: 4),
                  CreditBalanceText(
                    style: size14W700(),
                  ),
                  // Text(
                  //   myCreditViewModel.getCreditLogHistory?.remainingCredits
                  //           .toString() ??
                  //       '0',
                  //   style: size14W700(),
                  // ),
                ],
              ),
            ),
            // const SizedBox(width: 5),
            IconButton(
              tooltip: LocalizationService.translate('notification_icon'),
              icon: SvgPicture.asset(
                isUnread ?? false
                    ? ImageConst.notificationsUnread
                    : ImageConst.notificationsReadIcon,
                height: isUnread ?? false ? 24 : 20,
                semanticsLabel:
                    LocalizationService.translate('notification_icon'),
              ),
              onPressed: () {
                context.push(RoutePath.notification);
              },
            ),
          ],
        ),
      ],
    );
  }
}
