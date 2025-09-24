import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/account_menu_page/widgets/account_menu_item_card.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class AccountMenuPage extends ConsumerWidget {
  const AccountMenuPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashBoardState = ref.watch(dashboardViewModelProvider);
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        leading: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            context.pop();
          },
          child: Icon(
            semanticLabel: LocalizationService.translate('back_arrow'),
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: GestureDetector(
          onTap: () {
            context.push(RoutePath.connectSocialNetworkPage);
          },
          child: SvgPicture.asset(
            ImageConst.newAppBarIconLogo,
            semanticsLabel: LocalizationService.translate('new_app_bar_icon'),
            height: 30,
            width: 30,
            colorFilter: const ColorFilter.mode(
              Colors.white,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 30,
          ),
          GradientBorderAvatar(
            height: 75,
            width: 75,
            imageUrl: dashBoardState.loginUserData?.profileImagePath,
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            semanticsLabel: LocalizationService.translate(
              'welcome_back',
            ),
            '${LocalizationService.translate(
              'welcome_back',
            )},',
            style: size32W700(
              textColor: Colors.white,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            "@${dashBoardState.loginUserData?.firstName ?? ''}",
            style: size32W700(
              textColor: ColorConst.gradientColor1,
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              //  ref
              //       .read(explorePageViewModelProvider.notifier)
              //       .changeCategoryIndex(
              //         1,
              //         'My Favorites',
              //         'My Favorites',
              //       );
              // context.pop();
              context.push(RoutePath.favoritesPage);
            },
            child: AccountMenuItemCard(
              title: 'My Favorites',
              imageIcon: ImageConst.favoriteWhiteIcon,
              showArrowIcon: true,
              semanticLabel:
                  LocalizationService.translate('my_favorite_menu_option'),
              iconLable: LocalizationService.translate('favorite_icon'),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              context.push(RoutePath.myCreditPage);
            },
            child: AccountMenuItemCard(
              semanticLabel:
                  LocalizationService.translate('my_credits_menu_option'),
              title: 'My Credits',
              imageIcon: ImageConst.starsWhiteIcon,
              showArrowIcon: true,
              iconLable: LocalizationService.translate('credits_icon'),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              context.push(RoutePath.settings);
            },
            child: AccountMenuItemCard(
              semanticLabel:
                  LocalizationService.translate('settings_menu_option'),
              title: 'Settings',
              imageIcon: ImageConst.settingsWhiteIcon,
              showArrowIcon: true,
              iconLable: LocalizationService.translate('settings_icon'),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              context.push(RoutePath.selectAccountRolePage);
            },
            child: AccountMenuItemCard(
              semanticLabel:
                  LocalizationService.translate('become_creator_menu_option'),
              title: 'Become a Creator',
              imageIcon: ImageConst.videoCameraFrontIcon,
              showArrowIcon: true,
              iconLable: LocalizationService.translate(
                'become_creator_video_camera_front_icon',
              ),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              // await ref
              //     .read(accountMenuViewModelProvider.notifier)
              //     .logout(context);
              logoutDialog(context, ref);
            },
            child: AccountMenuItemCard(
              semanticLabel:
                  LocalizationService.translate('logout_menu_option'),
              title: 'Log Out',
              showArrowIcon: false,
              iconLable: LocalizationService.translate('logout_icon'),
            ),
          ),
        ],
      ),
    );
  }

  void logoutDialog(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog.adaptive(
        backgroundColor: ColorConst.appBarBgColor,
        title: Text(
          LocalizationService.translate('logout'),
          style: size20W700(
            textColor: Colors.black,
            lineHeight: 1.28,
            letterSpacing: 0.27,
          ),
        ),
        content: Text(
          LocalizationService.translate('logout_message'),
          style: size18W700(
            textColor: Colors.black,
            lineHeight: 1.28,
            letterSpacing: 0.27,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(descopeServiceProvider).logout(context);
              context.pop(); // Close the dialog
            },
            child: Text(
              LocalizationService.translate('ok'),
              style: size18W700(
                textColor: Colors.black,
                lineHeight: 1.28,
                letterSpacing: 0.27,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              context.pop(); // Close the dialog
            },
            child: Text(
              LocalizationService.translate('cancel'),
              style: size18W700(
                textColor: Colors.black,
                lineHeight: 1.28,
                letterSpacing: 0.27,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
