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

class EngagementPage extends ConsumerWidget {
  const EngagementPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final atGlanceList = <CountTitle>[
      CountTitle(12, 'NEW SUBS'),
      CountTitle(150, 'SUBSCRIBED CHATS'),
      CountTitle(37, 'FREE CHATS'),
      CountTitle(187, 'TOTAL CHATS'),
    ];
    final instructionList = <CountTitle>[
      CountTitle(12, 'AUDIO MESSAGES'),
      CountTitle(64, 'VIDEO MESSAGES'),
      CountTitle(80, 'VIDEO CALLS'),
      CountTitle(156, 'INTERACTIONS'),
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
                        'engagements_text_logo',
                      ),
                      ImageConst.engagementsLogo,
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
                              'At a Glance',
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 1.5,
                              ),
                              itemCount: atGlanceList.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: ColorConst.cardBgColor,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        atGlanceList[index].count.toString(),
                                        style: size48W500(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        atGlanceList[index].title,
                                        style: size12W900(
                                          textColor: ColorConst.labelColor,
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
                              'Interactions',
                              style: size14W700(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount
                                  (
                                crossAxisCount: 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 1.5,
                              ),
                              itemCount: instructionList.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: ColorConst.cardBgColor,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        instructionList[index].count.toString(),
                                        style: size48W500(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        instructionList[index].title,
                                        style: size12W900(
                                          textColor: ColorConst.labelColor,
                                          lineHeight: 1.33,
                                          letterSpacing: 1.2,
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

class CountTitle {
  CountTitle(this.count, this.title);
  final int count;
  final String title;

  // Optional: for debugging or logging
  @override
  String toString() => 'CountTitle(count: $count, title: $title)';
}
