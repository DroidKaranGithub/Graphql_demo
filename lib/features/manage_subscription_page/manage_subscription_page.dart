import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/manage_subscription_viewmodel.dart';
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
    // ✅ Trigger API call once when this page is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(manageSubscriptionViewModelProvider.notifier)
          .getMySubscriptions();
    });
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
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ManageSubscribedUserList(),
          ],
        ),
      ),
    );
  }
}
