import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/manage_subscription_viewmodel.dart';
import 'package:flutter_avatar_connex/shimmer_effect/manage_subscription_shimmer.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ManageSubscribedUserList extends ConsumerWidget {
  const ManageSubscribedUserList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(manageSubscriptionViewModelProvider);
    return Expanded(
      child: viewModel.isLoading
          ? const ManageSubscriptionsShimmer()
          : viewModel.newSubscriptionList == null ||
                  viewModel.newSubscriptionList!.isEmpty
              ? Center(
                  child: Text(
                    'No Subscrition found',
                    style: size18W700(
                      textColor: Colors.white,
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: viewModel.newSubscriptionList?.length,
                  itemBuilder: (context, index) {
                    final listData = viewModel.newSubscriptionList?[index];
                    return GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        context.push(
                          RoutePath.subscriptionUserDetailsPage,
                          extra: listData,
                        );
                      },
                      child: Container(
                        height: 100,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                GradientBorderAvatar(
                                  height: 60,
                                  width: 60,
                                  imageUrl: listData?.profileImage,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      listData?.displayName ?? '',
                                      style: size14W700(
                                        textColor: Colors.white,
                                        lineHeight: 1.28,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      listData?.username ?? '',
                                      style: size14W500(
                                        textColor: ColorConst.fontAppColor,
                                        lineHeight: 1.28,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "\$${listData?.planAmount?.toStringAsFixed(2) ?? ''}/mo.",
                                  style: size14W700(
                                    textColor: ColorConst.fontAppColor,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
