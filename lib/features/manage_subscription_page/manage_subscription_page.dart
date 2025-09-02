import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/subscription_page_widget/manage_subscribed_user_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ManageSubscriptionPage extends ConsumerWidget {
  const ManageSubscriptionPage({super.key});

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
          icon: Icon(
            semanticLabel: LocalizationService.translate('back_arrow'),
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: Text(
          LocalizationService.translate('manage_subscripation_page'),
          style: size18W700(
            textColor: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        centerTitle: true,
        // title: SvgPicture.asset(
        //   ImageConst.appBarLogo,
        // ),
        // actions: [
        //   Padding(
        //     padding: const EdgeInsets.all(8),
        //     child: Text(
        //       'Done',
        //       style: size14W700(
        //         textColor: ColorConst.lineBgColor,
        //         letterSpacing: 0.2,
        //       ),
        //     ),
        //   ),
        // ],
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const SizedBox(
            //   height: 10,
            // ),
            // SvgPicture.asset(ImageConst.subscriptionsLogo),
            // const SizedBox(
            //   height: 20,
            // ),
            ManageSubscribedUserList(),
          ],
        ),
      ),
    );
  }
}
