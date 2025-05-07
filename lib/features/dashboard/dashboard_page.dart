import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/custom_appbar.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page.dart';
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
      ChatPage(),
      SearchPage(),
    ];
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: const CustomAppBar(),
      body: IndexedStack(
        index: dashBoardState.currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: ColorConst.appBgColor,
        currentIndex: dashBoardState.currentIndex,
        onTap: (index) {
          ref.read(dashboardViewModelProvider.notifier).changeIndex(index);
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              ImageConst.homeBottomIcon,
              height: 24,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              ImageConst.chatBottomIcon,
              height: 24,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              ImageConst.searchBottomIcon,
              height: 24,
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
