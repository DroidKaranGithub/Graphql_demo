import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class TransactionsListPage extends ConsumerWidget {
  const TransactionsListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final atGlanceList = <Map<String, String>>[
      {
        'amount': r'$477.45',
        'message': 'INTERACTIONS',
      },
      {
        'amount': r'$87.53',
        'message': 'TIPS',
      },
      {
        'amount': r'$564.98',
        'message': 'TOTAL REVENUE',
      },
    ];
    return DefaultTabController(
      length: 4,
      child: Scaffold(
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
                    Row(
                      children: [
                        SvgPicture.asset(
                          semanticsLabel: LocalizationService.translate(
                        'notification_icon',
                      ),
                          ImageConst.notificationsReadIcon,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        const GradientBorderAvatar(
                          height: 30,
                          width: 30,
                        ),
                      ],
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
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                       semanticsLabel: LocalizationService.translate(
                        'transaction_text_logo',
                      ),
                      ImageConst.transactionsLogo,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        context.pop();
                      },
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: ColorConst.lineBgColor,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(
                color: ColorConst.lineBgColor,
                height: 2,
              ),
              const SizedBox(
                height: 10,
              ),
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                indicatorAnimation: TabIndicatorAnimation.elastic,
                labelColor: Colors.white,
                padding: EdgeInsets.zero,
                dividerColor: ColorConst.lineBgColor,
                dividerHeight: 2.5,
                unselectedLabelColor: Colors.white.withValues(
                  alpha: 0.5,
                ),
                indicatorColor: ColorConst.gradientColor1,
                labelStyle: size14W400(
                  textColor: Colors.white,
                  lineHeight: 1.28,
                  letterSpacing: 0.28,
                ),
                unselectedLabelStyle: size14W400(
                  textColor: Colors.white.withValues(
                    alpha: 0.5,
                  ),
                  lineHeight: 1.28,
                  letterSpacing: 0.28,
                ),
                labelPadding: const EdgeInsets.symmetric(horizontal: 20),
                tabs: const [
                  Tab(text: 'Today'),
                  Tab(text: 'This Week'),
                  Tab(text: 'Month'),
                  Tab(text: 'Last 90 Days'),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              // TabBarView
              Expanded(
                child: TabBarView(
                  children: List.generate(
                    4,
                    (_) => SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'At A Glance',
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: atGlanceList.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: ColorConst.cardBgColor,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        atGlanceList[index]['amount']
                                            .toString(),
                                        style: size24W500(
                                          textColor: Colors.white,
                                          lineHeight: 1.50,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        atGlanceList[index]['message']
                                            .toString(),
                                        style: size12W900(
                                          lineHeight: 1.33,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Text(
                              'Activity',
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 15,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: ColorConst.cardBgColor,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Dec 20, 2024',
                                            style: size14W400(
                                              textColor: Colors.white,
                                              lineHeight: 1.29,
                                              letterSpacing: 0.28,
                                            ),
                                          ),
                                          Text(
                                            '8:55PM',
                                            style: size10W400(
                                              textColor:
                                                  Colors.white.withValues(
                                                alpha: 0.5,
                                              ),
                                              lineHeight: 1.6,
                                              letterSpacing: 0.2,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'David Jones',
                                            style: size14W400(
                                              textColor: Colors.white,
                                              lineHeight: 1.29,
                                              letterSpacing: 0.28,
                                            ),
                                          ),
                                          Text(
                                            '**** **** **** 0123',
                                            style: size10W400(
                                              textColor:
                                                  Colors.white.withValues(
                                                alpha: 0.5,
                                              ),
                                              lineHeight: 1.6,
                                              letterSpacing: 0.2,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      Text(
                                        r'+$5.99',
                                        style: size14W700(
                                          textColor: ColorConst.greenColor,
                                          lineHeight: 1.29,
                                          letterSpacing: 0.28,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const BottomPartWidget(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
