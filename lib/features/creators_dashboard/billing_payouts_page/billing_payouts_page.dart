import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class BillingAndPayoutsPage extends ConsumerWidget {
  const BillingAndPayoutsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                    semanticsLabel: LocalizationService.translate(
                      'avatar_connex_logo',
                    ),
                    ImageConst.avatarConnexLogo,
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                          'notification_icon',
                        ),
                        ImageConst.notificationsReadIcon,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      const GradientBorderAvatar(
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Divider(
              color: ColorConst.lineBgColor,
              height: 2,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                    semanticsLabel: LocalizationService.translate(
                      'billing_payout_text_logo',
                    ),
                    ImageConst.billingPayoutsLogo,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: ColorConst.lineBgColor,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              color: ColorConst.lineBgColor,
              height: 2,
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 5,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'billing_info',
                            ),
                            LocalizationService.translate(
                              'billing_info',
                            ),
                            style: size32W600(
                              textColor: Colors.white,
                              lineHeight: 1.5,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'credit_card_details',
                            ),
                            LocalizationService.translate(
                              'credit_card_details',
                            ),
                            style: size12W900(
                              textColor: ColorConst.fontAppColor,
                              lineHeight: 1.33,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Card Number'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: '',
                            text: '●●●● ●●●● ●●●● 0123',
                            prefixIcon: Icons.payment,
                            suffixIcon: Icons.check_circle_outline,
                            suffixIconColor: ColorConst.gradientColor1,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildFieldTitle('Expiration'),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    buildTextField(
                                      hint: 'MM/YY',
                                      suffixIcon: Icons.help_sharp,
                                      suffixIconColor: Colors.white.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildFieldTitle('CVV'),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    buildTextField(
                                      hint: '123',
                                      suffixIcon: Icons.help_sharp,
                                      suffixIconColor: Colors.white.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Name on Card'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: '',
                            text: 'Ruby Collins',
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('ZIP'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: '12345',
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'billing_address',
                            ),
                            LocalizationService.translate(
                              'billing_address',
                            ),
                            style: size12W900(
                              textColor: ColorConst.fontAppColor,
                              lineHeight: 1.33,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildFieldTitle('First Name'),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    buildTextField(
                                      hint: '',
                                      text: 'Ruby',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildFieldTitle('Last Name'),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    buildTextField(
                                      hint: '',
                                      text: 'Collins',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Street Address Line 1'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: 'Your Street',
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Street Address Line 2'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: 'Your Street',
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildFieldTitle('State'),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    buildTextField(
                                      hint: 'AA',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildFieldTitle('ZIP'),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    buildTextField(
                                      hint: '12345',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Country'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: 'USA',
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'payout_info',
                            ),
                            LocalizationService.translate(
                              'payout_info',
                            ),
                            style: size32W600(
                              textColor: Colors.white,
                              lineHeight: 1.5,
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'bank_info',
                            ),
                            LocalizationService.translate(
                              'bank_info',
                            ),
                            style: size12W900(
                              textColor: ColorConst.fontAppColor,
                              lineHeight: 1.33,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Bank Name'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: 'Bank Name',
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Account Type'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: 'Select',
                            suffixIcon: Icons.arrow_drop_down,
                            suffixIconColor:
                                Colors.white.withValues(alpha: 0.5),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Routing #'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: 'Alredy On File',
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Account #'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: 'Alredy On File',
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'bank_info',
                            ),
                            LocalizationService.translate(
                              'bank_info',
                            ),
                            style: size12W900(
                              textColor: ColorConst.fontAppColor,
                              lineHeight: 1.33,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Email'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: '',
                            text: 'ruby.collins@email.com',
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'subscription_pricing',
                            ),
                            LocalizationService.translate(
                              'subscription_pricing',
                            ),
                            style: size32W600(
                              textColor: Colors.white,
                              lineHeight: 1.5,
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            semanticsLabel: LocalizationService.translate(
                              'monthly_cost',
                            ),
                            LocalizationService.translate(
                              'monthly_cost',
                            ),
                            style: size12W900(
                              textColor: ColorConst.fontAppColor,
                              lineHeight: 1.33,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          buildFieldTitle('Subscribers Pay'),
                          const SizedBox(
                            height: 5,
                          ),
                          buildTextField(
                            hint: '',
                            text: r'$5.99',
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () {
                                    context.pop();
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: ColorConst.btnBgColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        semanticsLabel:
                                            LocalizationService.translate(
                                          'cancel',
                                        ),
                                        LocalizationService.translate(
                                          'cancel',
                                        ),
                                        style: size18W700(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () {},
                                  child: Container(
                                    width: double.infinity,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: ColorConst.btnBgColor,
                                      borderRadius: BorderRadius.circular(8),
                                      gradient: const LinearGradient(
                                        colors: [
                                          ColorConst.gradientColor1,
                                          ColorConst.gradientColor2,
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        semanticsLabel:
                                            LocalizationService.translate(
                                          'update',
                                        ),
                                        LocalizationService.translate(
                                          'update',
                                        ),
                                        style: size18W700(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const BottomPartWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFieldTitle(String title) {
    return Text(
      title,
      style: size14W700(
        textColor: Colors.white,
        lineHeight: 1.29,
      ),
    );
  }

  Widget buildTextField({
    required String hint,
    String? text,
    IconData? suffixIcon,
    IconData? prefixIcon,
    Color? suffixIconColor,
    Color? prefixIconColor,
  }) {
    return TextField(
      controller: TextEditingController(text: text ?? ''),
      style: size14W400(
        textColor: Colors.white,
        lineHeight: 1.29,
        letterSpacing: 0.28,
      ),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
        hintText: hint,
        hintStyle: size14W400(
          textColor: ColorConst.labelColor,
          lineHeight: 1.28,
          letterSpacing: 0.2,
        ),
        filled: true,
        fillColor: Colors.transparent,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ColorConst.lineBgColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ColorConst.gradientColor1,
          ),
        ),
        suffixIcon: suffixIcon != null
            ? Icon(
                suffixIcon,
                color: suffixIconColor ?? ColorConst.gradientColor1,
              )
            : null,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: ColorConst.gradientColor1)
            : null,
      ),
    );
  }
}
