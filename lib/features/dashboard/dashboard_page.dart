import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/chat_list_page.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/custom_appbar.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DashBoardPage extends ConsumerWidget {
  const DashBoardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashBoardState = ref.watch(dashboardViewModelProvider);
    const screens = [
      ExplorePage(),
      ChatListPage(),
      SearchPage(),
    ];
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: const CustomAppBar(
        canNavigate: true,
      ),
      body: IndexedStack(
        index: dashBoardState.currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: ColorConst.appBgColor,
        currentIndex: dashBoardState.currentIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          ref.read(dashboardViewModelProvider.notifier).changeIndex(index);
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              ImageConst.homeBottomUnselectedIcon,
              height: 26,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              ImageConst.homeBottomSelectedIcon,
              height: 26,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              ImageConst.chatBottomUnselectedIcon,
              height: 22,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              ImageConst.chatBottomSelected1Icon,
              height: 24,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              ImageConst.searchBottomUnselectedIcon,
              height: 22,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              ImageConst.searchBottomSelectedIcon,
              height: 26,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
