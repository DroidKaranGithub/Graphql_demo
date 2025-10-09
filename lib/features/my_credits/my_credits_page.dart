import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/custom_button_with_gradient.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credits_widgets/purchases_credits_list.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credits_widgets/usage_credits_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/credit_balance_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class MyCreditsPage extends ConsumerWidget {
  const MyCreditsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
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
          title: SvgPicture.asset(ImageConst.newAppBarIconLogo),
        ),
        body: Stack(
          children: [
            Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      ImageConst.starsColorIcon,
                      height: 20,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      LocalizationService.translate('my_credits'),
                      style: size14W700(
                        textColor: ColorConst.fontAppColor,
                        letterSpacing: 0.28,
                      ),
                    ),
                  ],
                ),
                // Text(
                //   vm.getCreditLogHistory?.remainingCredits.toString() ?? '0',
                // style: GoogleFonts.urbanist(
                //   color: ColorConst.fontAppColor,
                //   fontWeight: FontWeight.w400,
                //   fontSize: 68,
                //   height: 0,
                // ),
                // ),
                CreditBalanceText(
                  style: GoogleFonts.urbanist(
                    color: ColorConst.fontAppColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 68,
                    height: 0,
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),
                TabBar(
                  tabAlignment: TabAlignment.fill,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorAnimation: TabIndicatorAnimation.linear,
                  labelColor: Colors.white,
                  padding: EdgeInsets.zero,
                  dividerColor: ColorConst.lineBgColor,
                  dividerHeight: 2.5,
                  unselectedLabelColor: Colors.white.withValues(
                    alpha: 0.5,
                  ),
                  indicatorColor: ColorConst.gradientColor1,
                  labelStyle: GoogleFonts.urbanist(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    height: 1.286,
                    letterSpacing: 0.28,
                  ),
                  unselectedLabelStyle: GoogleFonts.urbanist(
                    color: Colors.white.withValues(
                      alpha: 0.5,
                    ),
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    height: 1.286,
                    letterSpacing: 0.28,
                  ),
                  labelPadding: const EdgeInsets.symmetric(horizontal: 20),
                  tabs: [
                    Tab(text: LocalizationService.translate('purchases')),
                    Tab(text: LocalizationService.translate('usage')),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                // TabBarView
                const Expanded(
                  child: TabBarView(
                    children: [
                      PurchasesCreditsList(),
                      UsageCreditsList(),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: CustomButtonWithGradient(
                text: LocalizationService.translate(
                  'add_credits',
                ),
                onPressed: () {
                  context.push(RoutePath.addCredits);
                },
                useGradient: true,
              ),
            ),
            // if (vm.isLoading)
            //   const Center(
            //     child: CircularProgressIndicator(
            //       color: ColorConst.gradientColor1,
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}
