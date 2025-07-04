import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/account_menu_page/account_menu_viewmodel.dart';
import 'package:flutter_avatar_connex/features/account_menu_page/widgets/account_menu_item_card.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_viewmodel.dart';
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
          child: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: SvgPicture.asset(
          ImageConst.newAppBarIconLogo,
          height: 30,
          width: 30,
          colorFilter: const ColorFilter.mode(
            Colors.white,
            BlendMode.srcIn,
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 30,
          ),
          const GradientBorderAvatar(
            height: 75,
            width: 75,
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            'Welcome back,',
            style: size32W700(
              textColor: Colors.white,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            '@DaveyJ',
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
              ref.read(dashboardViewModelProvider.notifier).changeIndex(0);
              ref
                  .read(explorePageViewModelProvider.notifier)
                  .changeCategoryIndex(1);
              context.pop();
            },
            child: const AccountMenuItemCard(
              title: 'My Favorites',
              imageIcon: ImageConst.favoriteWhiteIcon,
              showArrowIcon: true,
            ),
          ),
          const AccountMenuItemCard(
            title: 'My Credits',
            imageIcon: ImageConst.starsWhiteIcon,
            showArrowIcon: true,
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              context.push(RoutePath.settings);
            },
            child: const AccountMenuItemCard(
              title: 'Settings',
              imageIcon: ImageConst.settingsWhiteIcon,
              showArrowIcon: true,
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () async {
              await ref
                  .read(accountMenuViewModelProvider.notifier)
                  .logout(context);
            },
            child: const AccountMenuItemCard(
              title: 'Log Out',
              showArrowIcon: false,
            ),
          ),
        ],
      ),
    );
  }
}
