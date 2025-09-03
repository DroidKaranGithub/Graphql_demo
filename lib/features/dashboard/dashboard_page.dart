import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/chat_list_page.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/custom_appbar.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DashBoardPage extends ConsumerWidget {
  const DashBoardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashBoardState = ref.watch(dashboardViewModelProvider);
    // Pre-initialize ExplorePageViewModel when Dashboard loads
    // This ensures the ViewModel is ready before the user navigates to it
    ref.watch(explorePageViewModelProvider);

    debugPrint('Dashboard State called 1');
    // const screens = [
    //   ExplorePage(),
    //   ChatListPage(),
    //   SearchPage(),
    // ];
    debugPrint('Dashboard State called 2');
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: const CustomAppBar(
        canNavigate: true,
      ),
      body: Builder(
        builder: (context) {
          switch (dashBoardState.currentIndex) {
            case 0:
              return const ExplorePage();
            case 1:
              return const ChatListPage();
            case 2:
              return const SearchPage();
            default:
              return const ExplorePage();
          }
        },
      ),

      // IndexedStack(
      //   index: dashBoardState.currentIndex,
      //   children: screens,
      // ),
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
              semanticsLabel:
                  LocalizationService.translate('home_bottom_icon_option'),
              ImageConst.homeBottomUnselectedIcon,
              height: 26,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              semanticsLabel:
                  LocalizationService.translate('home_bottom_icon_option'),
              ImageConst.homeBottomSelectedIcon,
              height: 26,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              semanticsLabel:
                  LocalizationService.translate('chat_bottom_icon_option'),
              ImageConst.chatBottomUnselectedIcon,
              height: 22,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              semanticsLabel:
                  LocalizationService.translate('chat_bottom_icon_option'),
              ImageConst.chatBottomSelected1Icon,
              height: 24,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              semanticsLabel:
                  LocalizationService.translate('search_bottom_icon_option'),
              ImageConst.searchBottomUnselectedIcon,
              height: 22,
              colorFilter:
                  const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            activeIcon: SvgPicture.asset(
              semanticsLabel:
                  LocalizationService.translate('search_bottom_icon_option'),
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
