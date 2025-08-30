import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CreditsList extends ConsumerWidget {
  const CreditsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(addCreditsViewModelProvider);
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Exactly 3 items per row
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: vm.creditPlansResponse.listCreditPlans?.length,
        itemBuilder: (context, index) {
          final planData = vm.creditPlansResponse.listCreditPlans?[index];
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              ref.read(addCreditsViewModelProvider.notifier).changeIndex(index);
              context.push(RoutePath.selectedCreditPlanWithPaymentMethodPage);
              ref
                  .read(addCreditsViewModelProvider.notifier)
                  .changePage(isChanged: true);
              ref
                  .read(addCreditsViewModelProvider.notifier)
                  .selectedCreditPlan(planData!);
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: vm.selectedIndex == index
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF9557F1),
                          Color(0xFFFFFFFF),
                        ],
                      )
                    : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                margin: const EdgeInsets.all(1),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: vm.selectedIndex == index
                      ? ColorConst.btnBgColor
                      : Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SvgPicture.asset(
                      semanticsLabel: LocalizationService.translate(
                        'credits_icon',
                      ),
                      ImageConst.stars,
                      height: 24,
                      width: 24,
                    ),
                    Text(
                      planData?.credits?.toString() ?? '0',
                      style: size32W600(
                        textColor: Colors.white,
                        lineHeight: 1.5,
                      ),
                    ),
                    Text(
                      semanticsLabel: LocalizationService.translate(
                        'credits',
                      ),
                      LocalizationService.translate(
                        'credits',
                      ).toUpperCase(),
                      style: size12W900(
                        textColor: Colors.white,
                        lineHeight: 1.3,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      '\$ ${planData?.price?.toStringAsFixed(2)}',
                      style: size20W500(
                        textColor: Colors.white,
                        lineHeight: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
