// https://stackoverflow.com/questions/77136700/flutter-how-to-show-a-list-inside-another-list

import 'package:flutter/material.dart';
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
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        leading: IconButton(
          tooltip: LocalizationService.translate('back_arrow'),
          onPressed: () {
            context.pop();
          },
          icon: Icon(
            semanticLabel: LocalizationService.translate('back_arrow'),
            Icons.arrow_back,
            color: Colors.white,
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
                  :
                  // ListView.builder(
                  //     itemCount: vm.notificationList?.length ?? 0,
                  //     itemBuilder: (context, index) {
                  //       final items = vm.notificationList?[index];
                  //       return
                  // Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                        // Text(
                        //   'Today',
                        //   style: size14W700(
                        //     lineHeight: 1.28,
                        //   ),
                        // ),
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: vm
                                  .notificationList
                                  ?.data
                                  ?.getNotificationList
                                  ?.notifications
                                  ?.length ??
                              0,
                          itemBuilder: (context, index) {
                            final items = vm.notificationList?.data
                                ?.getNotificationList?.notifications?[index];
                            return Container(
                              margin: const EdgeInsets.only(top: 10),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: ColorConst.cardBgColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // if (items[index]['image'] 
                                  //== ImageConst.stars)
                                  SvgPicture.asset(
                                    ImageConst.stars,
                                    height: 25,
                                  ),
                                  // else
                                  //   GradientBorderAvatar(
                                  //     height: 25,
                                  //     width: 25,
                                  //     imageUrl: items[index]['image'] 
                                  //as String,
                                  //   ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: 2),
                                        Text(
                                          items?.title ?? '',
                                          style: size14W700(
                                            textColor: Colors.white,
                                            lineHeight: 1.28,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          items?.message ?? '',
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
                                        items?.timePeriod ?? '',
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
                        // const SizedBox(height: 20),
                    //   ],
                    // ),
              //   },
              // ),
            ),
          ],
        ),
      ),
    );
  }
}
