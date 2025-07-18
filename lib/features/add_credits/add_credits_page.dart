import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_viewmodel.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/credits_list.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/payment_methods_list.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_widgets/slider_confirm_button.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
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
        automaticallyImplyLeading: false,
        // leading: IconButton(
        //   icon: SvgPicture.asset(ImageConst.arrowBack),
        //   onPressed: () {

        //   },
        // ),
        // title: SvgPicture.asset(ImageConst.addCreditsLogo),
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
              ref.read(addCreditsViewModelProvider.notifier).changeIndex(-1);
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
      body: Column(
        children: [
          Divider(
            color: Colors.white.withValues(
              alpha: 0.15,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
             semanticsLabel: LocalizationService.translate(
              'what_you_can_do_with_credit',
            ),
            LocalizationService.translate('what_you_can_do_with_credit'),
            style: size20W700(),
          ),
          const SizedBox(
            height: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    ImageConst.starsColorIcon,
                    semanticsLabel:
                        LocalizationService.translate('credits_icon'),
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Text(
                    '40',
                    style: size14W700(
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    LocalizationService.translate('avatar_video_reply'),
                    semanticsLabel:
                        LocalizationService.translate('avatar_video_reply'),
                    style: size14W400(
                      textColor: Colors.white.withValues(alpha: 0.70),
                      lineHeight: 2.29,
                      letterSpacing: 0.28,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    ImageConst.starsColorIcon,
                    semanticsLabel:
                        LocalizationService.translate('credits_icon'),
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Text(
                    '20',
                    style: size14W700(
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    LocalizationService.translate('avatar_audio_reply'),
                    semanticsLabel:
                        LocalizationService.translate('avatar_audio_reply'),
                    style: size14W400(
                      textColor: Colors.white.withValues(alpha: 0.70),
                      lineHeight: 2.29,
                      letterSpacing: 0.28,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    ImageConst.starsColorIcon,
                    semanticsLabel:
                        LocalizationService.translate('credits_icon'),
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Text(
                    '0  ',
                    style: size14W700(
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    LocalizationService.translate('avatar_text_reply'),
                    semanticsLabel:
                        LocalizationService.translate('avatar_text_reply'),
                    style: size14W400(
                      textColor: Colors.white.withValues(alpha: 0.70),
                      lineHeight: 2.29,
                      letterSpacing: 0.28,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Divider(
            color: Colors.white.withValues(
              alpha: 0.15,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          if (vm.isPaymentMethodPage == false)
            const CreditsList()
          else
            const PaymentMethodsList(),
          // if (vm.isPaymentMethodPage == false)
          //   CustomButtonWithGradient(
          //     text: vm.selectedIndex == -1 ? 'Buy Credits' :
          //'Payment Method',
          //     onPressed: () {
          //       ref
          //           .read(addCreditsViewModelProvider.notifier)
          //           .changePage(isChanged: true);
          //     },
          //     useGradient: vm.selectedIndex != -1,
          //   )
          // else
          if (vm.isPaymentMethodPage == true)
            SlideConfirmButton(
              confirmedText: 'Continue',
              initialText: r'$19.99',
              onConfirm: () {},
              semanticLable: LocalizationService.translate(
                'confirm_payment_slider_button',
              ),
            ),
          const SizedBox(
            height: 25,
          ),
        ],
      ),
    );
  }
}
