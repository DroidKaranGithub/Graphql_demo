// https://stackoverflow.com/questions/77136700/flutter-how-to-show-a-list-inside-another-list

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/notification_page/notification_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class NotificationListWidget extends ConsumerWidget {
  const NotificationListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(notificationViewModelProvider);
    final dateGroupedData = <Map<String, dynamic>>[
      {
        'date': 'Today',
        'items': [
          {
            'image': ImageConst.stars,
            'title': 'Credit Running Low',
            'subtitle': '''
Add more credits to continue conversations with your favorite creators.''',
          },
          {
            'image': ImageConst.ruby,
            'title': 'New Chat from Ruby',
            'subtitle': 'You’ve got a chat waiting from Ruby.',
          },
        ],
      },
      {
        'date': 'This Week',
        'items': [
          {
            'image': ImageConst.stars,
            'title': '800 Credits Added',
            'subtitle': r'You spent $19.99 to refresh your available credits.',
          },
          {
            'image': ImageConst.ruby,
            'title': 'New Chat from @OliviaDiaz',
            'subtitle': 'You’ve got a chat waiting from Olivia.',
          },
        ],
      },
    ];
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        leading: IconButton(
          tooltip: LocalizationService.translate('back_arrow'),
          onPressed: () {
            context.pop();
          },
          icon: SvgPicture.asset(
            semanticsLabel: LocalizationService.translate('back_arrow'),
            ImageConst.arrowBack,
            height: 22,
            width: 22,
          ),
        ),
        title: SvgPicture.asset(
          semanticsLabel: LocalizationService.translate(
            'new_app_bar_icon',
          ),
          ImageConst.newAppBarIconLogo,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              semanticsLabel: LocalizationService.translate(
                'notification_text_logo',
              ),
              ImageConst.notificationsLogo,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: vm.isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : ListView.builder(
                      itemCount: dateGroupedData.length,
                      itemBuilder: (context, index) {
                        final items = dateGroupedData[index]['items']
                            as List<Map<String, dynamic>>;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dateGroupedData[index]['date'].toString(),
                              style: size14W700(
                                lineHeight: 1.28,
                              ),
                            ),
                            ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: items.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.only(top: 10),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: ColorConst.cardBgColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (items[index]['image'] ==
                                          ImageConst.stars)
                                        SvgPicture.asset(
                                          items[index]['image'] as String,
                                          height: 25,
                                        )
                                      else
                                        GradientBorderAvatar(
                                          height: 25,
                                          width: 25,
                                          imageUrl:
                                              items[index]['image'] as String,
                                        ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(height: 2),
                                            Text(
                                              items[index]['title'] as String,
                                              style: size14W700(
                                                textColor: Colors.white,
                                                lineHeight: 1.28,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              items[index]['subtitle']
                                                  as String,
                                              style: size14W400(
                                                textColor: Colors.white70,
                                                lineHeight: 1.28,
                                                letterSpacing: 0.42,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Row(
                                        children: [
                                          Text(
                                            '15m',
                                            style: size14W700(
                                              letterSpacing: 0.2,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 20),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
