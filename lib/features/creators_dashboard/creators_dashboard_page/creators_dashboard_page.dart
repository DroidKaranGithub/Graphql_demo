import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/creators_dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/dashboard_page_widgets/my_avatars_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/dashboard_page_widgets/subscribers_interactions_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/dashboard_page_widgets/transactions_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CreatorsDashboardPage extends ConsumerWidget {
  const CreatorsDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.watch(creatorsDashboardViewmodelProvider.notifier);
    final state = ref.watch(creatorsDashboardViewmodelProvider);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                          'avatar_connex_logo',
                        ),
                        ImageConst.avatarConnexLogo,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.push(RoutePath.notification);
                        },
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: SvgPicture.asset(
                                semanticsLabel: LocalizationService.translate(
                                  'notification_icon',
                                ),
                                ImageConst.notificationsReadIcon,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () {},
                              child: GradientBorderAvatar(
                                height: 30,
                                width: 30,
                                imageUrl: state.loginUserData?.profileImagePath,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Divider(
                  color: ColorConst.lineBgColor,
                  height: 2,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                          'dashboard_text_logo',
                        ),
                        ImageConst.dashboardLogo,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: viewmodel.toggleUpDown,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            state.isToggleUp
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: ColorConst.lineBgColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  color: ColorConst.lineBgColor,
                  height: 2,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: state.isToggleUp
                        ? Column(
                            children: [
                              GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: viewmodel.toggleUpDown,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 16,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Dashboard',
                                        style: size20W500(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward,
                                        color: ColorConst.lineBgColor,
                                        size: 22,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: () {
                                  context.push(RoutePath.myAvatarsPage);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'My Avatars',
                                        style: size20W500(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward,
                                        color: ColorConst.lineBgColor,
                                        size: 22,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: () {
                                  context.push(RoutePath.chatLogsPage);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 16,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Chat Logs',
                                        style: size20W500(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward,
                                        color: ColorConst.lineBgColor,
                                        size: 22,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Performance',
                                      style: size20W500(
                                        textColor: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () {
                                        context.push(RoutePath.engagementPage);
                                      },
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Engagement',
                                              style: size20W500(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ColorConst.lineBgColor,
                                              size: 22,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () {
                                        context.push(
                                          RoutePath.transactionsListPage,
                                        );
                                      },
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Transactions',
                                              style: size20W500(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ColorConst.lineBgColor,
                                              size: 22,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Settings',
                                      style: size20W500(
                                        textColor: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () {
                                        context.push(RoutePath.myAccountPage);
                                      },
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'My Account',
                                              style: size20W500(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ColorConst.lineBgColor,
                                              size: 22,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () {
                                        context.push(RoutePath.myAccountPage);
                                      },
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Social Account',
                                              style: size20W500(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ColorConst.lineBgColor,
                                              size: 22,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () {
                                        context.push(
                                          RoutePath.passwordSettingsPage,
                                        );
                                      },
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Password',
                                              style: size20W500(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ColorConst.lineBgColor,
                                              size: 22,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTap: () {
                                        context
                                            .push(RoutePath.billingPayoutsPage);
                                      },
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(left: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Billing and Payouts',
                                              style: size20W500(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ColorConst.lineBgColor,
                                              size: 22,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: () {
                                  context.push(RoutePath.selectAccountRolePage);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 16,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Account Type',
                                        style: size20W500(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward,
                                        color: ColorConst.lineBgColor,
                                        size: 22,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: () {
                                  logoutDialog(context, ref);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 16,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Logout',
                                          style: size20W500(
                                            lineHeight: 1.29,
                                            textColor:
                                                ColorConst.logoutIconTextColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                            ],
                          )
                        : const Column(
                            children: [
                              SizedBox(
                                height: 20,
                              ),
                              TransactionsWidget(),
                              SizedBox(
                                height: 10,
                              ),
                              SubscribersAndInteractionsWidget(),
                              SizedBox(
                                height: 10,
                              ),
                              MyAvatarsWidget(),
                              BottomPartWidget(),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (state.isLoading)
          Container(
            color: Colors.transparent,
            width: double.infinity,
            height: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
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
