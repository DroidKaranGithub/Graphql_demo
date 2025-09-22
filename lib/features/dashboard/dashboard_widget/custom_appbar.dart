import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credit_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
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
    final dashBoardState = ref.watch(dashboardViewModelProvider);
    final myCreditViewModel = ref.watch(myCreditPageViewmodelProvider);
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
            imageUrl: dashBoardState.loginUserData?.profileImagePath,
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
                  Text(
                    myCreditViewModel.getCreditLogHistory?.remainingCredits
                            .toString() ??
                        '0',
                    style: size14W700(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            IconButton(
              tooltip: LocalizationService.translate('notification_icon'),
              icon: SvgPicture.asset(
                ImageConst.notificationsUnread,
                height: 24,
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
