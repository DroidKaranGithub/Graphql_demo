import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/custom_button_with_gradient.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_viewmodel.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/credits_list.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/payment_methods_list.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/slider_confirm_button.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AddCreditsPage extends ConsumerWidget {
  const AddCreditsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(addCreditsViewModelProvider);
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        leading: IconButton(
          icon: SvgPicture.asset(ImageConst.arrowBack),
          onPressed: () {
            ref.read(addCreditsViewModelProvider.notifier).changeIndex(-1);
            Navigator.of(context).pop();
          },
        ),
        title: SvgPicture.asset(ImageConst.addCreditsLogo),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (vm.isPaymentMethodPage == false)
              const CreditsList()
            else
              const PaymentMethodsList(),
            if (vm.isPaymentMethodPage == false)
              CustomButtonWithGradient(
                text: vm.selectedIndex == -1 ? 'Buy Credits' : 'Payment Method',
                onPressed: () {
                  ref
                      .read(addCreditsViewModelProvider.notifier)
                      .changePage(isChanged: true);
                },
                useGradient: vm.selectedIndex != -1,
              )
            else
              SlideConfirmButton(
                confirmedText: 'Continue',
                initialText: r'$19.99',
                onConfirm: () {},
              ),
          ],
        ),
      ),
    );
  }
}
