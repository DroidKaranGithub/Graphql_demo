import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PasswordUpdatePage extends ConsumerWidget {
  const PasswordUpdatePage({super.key});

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
        centerTitle: true,
        title: SvgPicture.asset(
          ImageConst.appBarLogo,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              'Done',
              style: size14W700(
                textColor: ColorConst.lineBgColor,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 10,
            ),
            SvgPicture.asset(ImageConst.passwordIcon),
            const SizedBox(
              height: 20,
            ),
            Text(
              'Forgot password?',
              style: size14W400(
                textColor: ColorConst.gradientColor1,
                lineHeight: 1.29,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Text(
              'New Password',
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 12,
                ),
                hintText: 'At least 8 characters',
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
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              'Confirm Password',
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 12,
                ),
                hintText: 'At least 8 characters',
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
              ),
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
