import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class AddCardPage extends ConsumerWidget {
  const AddCardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: SvgPicture.asset(
            ImageConst.arrowBack,
            height: 22,
            width: 22,
          ),
        ),
        title: Text(
          'Add Card',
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
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const SizedBox(
            //   height: 10,
            // ),
            // SvgPicture.asset(ImageConst.addCardLogo),
            // const SizedBox(
            //   height: 10,
            // ),
            buildFieldTitle('Card Number'),
            const SizedBox(
              height: 5,
            ),
            buildTextField(
              hint: '',
              prefixIcon: Icons.payment,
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
                      buildFieldTitle('Exp. Date'),
                      const SizedBox(
                        height: 5,
                      ),
                      buildTextField(
                        hint: 'MM/YY',
                        suffixIcon: Icons.help,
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
                      buildFieldTitle('CVC'),
                      const SizedBox(
                        height: 5,
                      ),
                      buildTextField(
                        hint: '123',
                        suffixIcon: Icons.help,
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
            buildFieldTitle('Country'),
            const SizedBox(
              height: 5,
            ),
            buildTextField(
              hint: 'Country',
              suffixIcon: Icons.arrow_drop_down,
              suffixIconColor: Colors.white.withValues(
                alpha: 0.5,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            buildFieldTitle('Zip Code'),
            const SizedBox(
              height: 5,
            ),
            buildTextField(
              hint: '12345',
            ),
            const Spacer(),
            // CustomButtonWithGradient(
            //   text: 'Save Card',
            //   onPressed: () {},
            //   useGradient: false,
            //   margin: 0,
            // ),
            Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: ColorConst.btnBgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  'Save Card',
                  style: size18W700(
                    textColor: Colors.white.withValues(
                      alpha: 0.30,
                    ),
                  ),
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
    IconData? suffixIcon,
    IconData? prefixIcon,
    Color? suffixIconColor,
    Color? prefixIconColor,
  }) {
    return TextField(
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
