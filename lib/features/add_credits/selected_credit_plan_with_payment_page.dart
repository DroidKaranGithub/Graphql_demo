import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_viewmodel.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/payment_methods_list.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/slider_confirm_button.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class SelectedCreditPlanWithPaymentMethodPage extends ConsumerWidget {
  const SelectedCreditPlanWithPaymentMethodPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(addCreditsViewModelProvider);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          appBar: AppBar(
            backgroundColor: ColorConst.appBgColor,
            automaticallyImplyLeading: false,
            title: Text(
              LocalizationService.translate('add_credits'),
              semanticsLabel: LocalizationService.translate('add_credits'),
              style: size18W700(
                textColor: Colors.white,
              ),
            ),
            actions: [
              IconButton(
                tooltip: LocalizationService.translate('close_icon'),
                onPressed: () {
                  ref
                      .read(addCreditsViewModelProvider.notifier)
                      .changeIndex(-1);
                  Navigator.of(context).pop();
                },
                icon: Icon(
                  semanticLabel: LocalizationService.translate('close_icon'),
                  Icons.close_rounded,
                  color: Colors.white,
                ),
              ),
            ],
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  semanticsLabel: 'Selected Plan',
                  'Selected Plan',
                  style: size14W700(
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  margin: const EdgeInsets.all(3),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    // : ColorConst.btnBgColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        semanticsLabel: 'Credits Icon',
                        ImageConst.starsColorIcon,
                        height: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 2),
                            Text(
                              semanticsLabel: 'Credits number',
                              '${vm.newCreditPlan?.credits} Credits',
                              style: size18W700(
                                textColor: Colors.white,
                                letterSpacing: 0.28,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '\$${vm.newCreditPlan?.price} (Tax included)',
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
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          ref
                              .read(addCreditsViewModelProvider.notifier)
                              .changeIndex(-1);
                          context.pop();
                        },
                        child: Row(
                          children: [
                            Text(
                              semanticsLabel: 'Change text',
                              'Change',
                              style: size14W700(
                                textColor: ColorConst.fontAppColor,
                                lineHeight: 1.28,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                const PaymentMethodsList(),
                if (vm.isPaymentMethodPage == true)
                  SlideConfirmButton(
                    confirmedText: 'Purchase in progress',
                    initialText: 'Slide to Pay \$${vm.newCreditPlan?.price}',
                    onConfirm: () {
                      if (!vm.isAddNewCardLoading) {
                        ref
                            .read(addCreditsViewModelProvider.notifier)
                            .creditPurchase(context);
                      }
                    },
                    semanticLable: LocalizationService.translate(
                      'confirm_payment_slider_button',
                    ),
                  ),
                const SizedBox(
                  height: 25,
                ),
              ],
            ),
          ),
        ),
        if (vm.isAddNewCardLoading)
          const SizedBox.expand(
            child: Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }
}
