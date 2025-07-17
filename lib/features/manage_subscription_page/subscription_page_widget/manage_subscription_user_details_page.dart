import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/subscription_page_widget/transactions_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ManageSubscriptionUserDetailsPage extends ConsumerWidget {
  const ManageSubscriptionUserDetailsPage({
    required this.userData,
    super.key,
  });
  final MockDataList userData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
        centerTitle: true,
        // title: SvgPicture.asset(
        //   ImageConst.appBarLogo,
        // ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              LocalizationService.translate('unsubscribe'),
              style: size14W700(
                textColor: ColorConst.gradientColor1,
                letterSpacing: 0.28,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 10,
            ),
            Container(
              height: 150,
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.only(top: 10),
              decoration: const BoxDecoration(
                color: ColorConst.cardBgColor,
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    8,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GradientBorderAvatar(
                    height: 100,
                    width: 100,
                    imageUrl: userData.image,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        userData.name1 ?? '',
                        style: size24W700(
                          textColor: Colors.white,
                          lineHeight: 1.33,
                        ),
                      ),
                      Text(
                        userData.price!.replaceAll('/mo', ' / Month'),
                        style: size24W700(
                          textColor: ColorConst.fontAppColor,
                          lineHeight: 1.33,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Subscribed since May 2024',
                        style: size14W500(
                          textColor: Colors.white.withValues(alpha: 0.5),
                          lineHeight: 1.29,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocalizationService.translate('transaction'),
                  style: size14W700(
                    textColor: ColorConst.gradientColor1,
                    lineHeight: 1.29,
                  ),
                ),
                // Row(
                //   children: [
                //     Text(
                //       'Date (Newest)',
                //       style: size14W700(
                //         textColor: Colors.white.withValues(alpha: 0.5),
                //         lineHeight: 1.29,
                //       ),
                //     ),
                //     Icon(
                //       Icons.swap_vert,
                //       color: Colors.white.withValues(alpha: 0.5),
                //     ),
                //   ],
                // ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            const TransactionsList(),
          ],
        ),
      ),
    );
  }
}
