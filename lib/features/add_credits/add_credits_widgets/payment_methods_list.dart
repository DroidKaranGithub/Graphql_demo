import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';

import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/payment_method_list_shimmer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class PaymentMethodsList extends ConsumerWidget {
  const PaymentMethodsList({
    this.onTap = false,
    this.color,
    super.key,
  });

  final bool? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(addCreditsViewModelProvider);
    final state = ref.read(addCreditsViewModelProvider.notifier);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Text(
            semanticsLabel: LocalizationService.translate(
              'payment_methods',
            ),
            LocalizationService.translate(
              'payment_methods',
            ),
            style: size14W700(
              textColor: color ?? Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          if (vm.isLoading)
            const PaymentMethodListShimmer()
          else if (vm.listPaymentMethodsResponse?.data.listPaymentMethods ==
                  null ||
              vm.listPaymentMethodsResponse!.data.listPaymentMethods.isEmpty)
            Visibility(
              visible: !vm.isLoading,
              child: Align(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    'No payment methods found.',
                    style: size16W400(
                      textColor: Colors.white,
                    ),
                  ),
                ),
              ),
            )
          else
            ListView.builder(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount:
                  vm.listPaymentMethodsResponse?.data.listPaymentMethods.length,
              itemBuilder: (context, index) {
                final listData = vm
                    .listPaymentMethodsResponse?.data.listPaymentMethods[index];
                if (vm.listPaymentMethodsResponse?.data
                        .listPaymentMethods[index].isDefault ??
                    false) {
                  debugPrint(
                    '''
Default Payment Method Found: ${listData?.stripePaymentMethodId}''',
                  );
                }
                return Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 5,
                  ),
                  decoration: BoxDecoration(
                    gradient: vm.selectedPaymentCardIndex == index
                        ? const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF9557F1),
                              Color(0xFFFFFFFF),
                            ],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTapDown: state.storeTapPosition,
                    onLongPress: () {
                      _showContextMenu(context, ref, int.parse(listData!.id!));
                    },
                    onTap: () {
                      ref.read(addCreditsViewModelProvider.notifier)
                        ..changePaymentCardIndex(index)
                        ..selectedCreditPaymentMethodId(
                          listData!.stripePaymentMethodId!,
                        );

                      debugPrint(
                        'ON TAP -> ${listData.stripePaymentMethodId!}',
                      );
                      // if (onTap! && index == 2) {
                      //   context.push(RoutePath.addCardPage);
                      // }
                    },
                    child: Container(
                      margin: const EdgeInsets.all(0.5),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: vm.selectedPaymentCardIndex != index
                            ? Colors.white.withValues(alpha: 0.05)
                            : ColorConst.btnBgColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 20,
                            width: 28,
                            padding: const EdgeInsets.symmetric(
                              vertical: 2,
                              horizontal: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: SvgPicture.asset(
                              semanticsLabel: LocalizationService.translate(
                                'payment_card_logo',
                              ),
                              listData?.cardBrand != null &&
                                      listData!.cardBrand!.contains('visa')
                                  ? ImageConst.visaCardLogo
                                  : ImageConst.masterCardLogo,
                              height: 22,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 2),
                                Text(
                                  semanticsLabel: 'Card Logo',
                                  listData?.cardBrand ?? '',
                                  style: size14W700(
                                    textColor: Colors.white,
                                    lineHeight: 1.28,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "**** **** **** ${listData?.cardLast4 ?? ''}",
                                  style: size14W400(
                                    textColor: Colors.white70,
                                    lineHeight: 1.28,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          if (listData?.isDefault ?? false)
                            Row(
                              children: [
                                Text(
                                  semanticsLabel: LocalizationService.translate(
                                    'default',
                                  ),
                                  LocalizationService.translate(
                                    'default',
                                  ),
                                  style: size14W700(
                                    textColor:
                                        Colors.white.withValues(alpha: 0.5),
                                    lineHeight: 1.28,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              ref
                  .read(addCreditsViewModelProvider.notifier)
                  .initiatePaymentMethod(context);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(
                vertical: 6,
                horizontal: 5,
              ),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.add,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          semanticsLabel: LocalizationService.translate(
                            'add_new_payment_methods',
                          ),
                          LocalizationService.translate(
                            'add_new_payment_methods',
                          ),
                          style: size14W700(
                            textColor: Colors.white,
                            lineHeight: 1.28,
                          ),
                        ),
                      ],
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

  void _showContextMenu(
    BuildContext context,
    WidgetRef ref,
    int paymentMethodId,
  ) {
    final vm = ref.watch(addCreditsViewModelProvider);
    showMenu<String>(
      color: ColorConst.lineBgColor,
      context: context,
      position: RelativeRect.fromRect(
        vm.tapPosition! &
            const Size(40, 40), // Position the menu relative to the tap
        Offset.zero & MediaQuery.of(context).size,
      ),
      items: <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'default',
          child: Text(
            textAlign: TextAlign.center,
            'Set as default',
            style: size14W700(
              textColor: Colors.white,
            ),
          ),
        ),
        PopupMenuItem<String>(
          value: 'cancel',
          child: Text(
            textAlign: TextAlign.center,
            'Cancel',
            style: size14W700(
              textColor: Colors.white,
            ),
          ),
        ),
      ],
    ).then((value) {
      if (value != null) {
        // Handle the selected option (e.g., perform an action)
        debugPrint('Selected: $value');
        if (value == 'default') {
          if (context.mounted) {
            ref
                .read(addCreditsViewModelProvider.notifier)
                .setDefaultPaymentMethodCall(
                  context,
                  paymentMethodId,
                );
          }
        } else {}
      }
    });
  }
}
