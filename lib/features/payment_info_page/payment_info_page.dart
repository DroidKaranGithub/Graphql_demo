import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/payment_methods_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PaymentInfoPage extends ConsumerWidget {
  const PaymentInfoPage({super.key});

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
        title: Text(
          LocalizationService.translate('payment_info'),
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
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const SizedBox(
            //   height: 10,
            // ),
            // SvgPicture.asset(ImageConst.paymentInfoLogo),
            // const SizedBox(
            //   height: 20,
            // ),
            PaymentMethodsList(
              hSize: 0,
              color: ColorConst.gradientColor1,
              onTap: true,
            ),
          ],
        ),
      ),
    );
  }
}
