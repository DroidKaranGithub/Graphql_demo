import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql/queries/get_my_subscriptions.graphql.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/manage_subscription_viewmodel.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/subscription_page_widget/transactions_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ManageSubscriptionUserDetailsPage extends ConsumerWidget {
  const ManageSubscriptionUserDetailsPage({
    required this.userData,
    super.key,
  });
  final Query$GetMySubscriptions$getMySubscriptions$subscriptions userData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(manageSubscriptionViewModelProvider);
    return Stack(
      children: [
        Scaffold(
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
            centerTitle: true,
            // title: SvgPicture.asset(
            //   ImageConst.appBarLogo,
            // ),
            actions: [
              TextButton(
                onPressed: () {
                  unSubscribeInfluencer(
                    context,
                    ref,
                    userData.stripeSubscriptionId!,
                  );
                },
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
                        imageUrl: userData.profileImage,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            userData.username ?? '',
                            style: size24W700(
                              textColor: Colors.white,
                              lineHeight: 1.33,
                            ),
                          ),
                          Text(
                            "\$${userData.planAmount?.toStringAsFixed(2) ?? ''} / Month.",
                            style: size24W700(
                              textColor: ColorConst.fontAppColor,
                              lineHeight: 1.33,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          // Text(
                          //   'Subscribed since May 2024',
                          //   style: size14W500(
                          //     textColor: Colors.white.withValues(alpha: 0.5),
                          //     lineHeight: 1.29,
                          //   ),
                          // ),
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
                TransactionsList(
                  transactionList: userData.transactions,
                ),
              ],
            ),
          ),
        ),
        if (vm.isLoading)
          Container(
            color: Colors.transparent,
            height: double.infinity,
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }

  void unSubscribeInfluencer(
    BuildContext context,
    WidgetRef ref,
    String subscriptionId,
  ) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog.adaptive(
        backgroundColor: ColorConst.appBarBgColor,
        title: Text(
          'iVatar',
          style: size20W700(
            textColor: Colors.black,
            lineHeight: 1.28,
            letterSpacing: 0.27,
          ),
        ),
        content: Text(
          'Are you sure you want to Unsubscribe this influencer?',
          style: size18W700(
            textColor: Colors.black,
            lineHeight: 1.28,
            letterSpacing: 0.27,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref
                  .read(manageSubscriptionViewModelProvider.notifier)
                  .cancelSubscription(context, subscriptionId);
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
