import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/creators_dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SubscribersAndInteractionsWidget extends ConsumerWidget {
  const SubscribersAndInteractionsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(creatorsDashboardViewmodelProvider);
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        context.push(RoutePath.engagementPage);
      },
      child: Row(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(right: 4, left: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: ColorConst.cardBgColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Subscribers',
                    style: size14W700(
                      textColor: Colors.white,
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    viewModel.totalSubscribers.toString(),
                    style: size48W500(
                      textColor: Colors.white,
                    ),
                  ),
                  Text(
                    'NEW SUBS THIS WEEK',
                    style: size12W900(
                      textColor: ColorConst.labelColor,
                      lineHeight: 1.33,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(right: 8, left: 4),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: ColorConst.cardBgColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Interactions',
                    style: size14W700(
                      textColor: Colors.white,
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    '156',
                    style: size48W500(
                      textColor: Colors.white,
                    ),
                  ),
                  Text(
                    'AVATAR INTERACTIONS',
                    style: size12W900(
                      textColor: ColorConst.labelColor,
                      lineHeight: 1.33,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
