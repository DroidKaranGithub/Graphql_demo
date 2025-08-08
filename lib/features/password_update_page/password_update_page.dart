import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/password_update_page/password_update_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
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
    final passwordUpdateState = ref.watch(passwordUpdateViewModelProvider);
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
        centerTitle: true,
        title: Text(
          LocalizationService.translate('change_password'),
          style: size18W700(
            textColor: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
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
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SvgPicture.asset(ImageConst.passwordIcon),
            const SizedBox(
              height: 15,
            ),
            // Text(
            //   'Forgot password?',
            //   style: size14W400(
            //     textColor: ColorConst.gradientColor1,
            //     lineHeight: 1.29,
            //     letterSpacing: 0.2,
            //   ),
            // ),

            Text(
              LocalizationService.translate('current_password'),
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            _buildPasswordField(
              hintText: LocalizationService.translate('enter_current_password'),
              onChanged: (value) => ref
                  .read(passwordUpdateViewModelProvider.notifier)
                  .updateCurrentPassword(value),
              hasError: passwordUpdateState.hasCurrentPasswordValidationError,
              errorText: passwordUpdateState.currentPasswordError,
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              LocalizationService.translate('new_password'),
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            _buildPasswordField(
              hintText: LocalizationService.translate('at_least_8_character'),
              onChanged: (value) => ref
                  .read(passwordUpdateViewModelProvider.notifier)
                  .updateNewPassword(value),
              hasError: passwordUpdateState.hasNewPasswordValidationError,
              errorText: passwordUpdateState.newPasswordError,
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              LocalizationService.translate('confirm_password'),
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            _buildPasswordField(
              hintText: LocalizationService.translate('at_least_8_character'),
              onChanged: (value) => ref
                  .read(passwordUpdateViewModelProvider.notifier)
                  .updateConfirmPassword(value),
              hasError: passwordUpdateState.hasConfirmPasswordValidationError,
              errorText: passwordUpdateState.confirmPasswordError,
            ),
            const Spacer(),
            GestureDetector(
              onTap: passwordUpdateState.isLoading
                  ? null
                  : () async {
                      final viewModel =
                          ref.read(passwordUpdateViewModelProvider.notifier);
                      final result = await viewModel.updatePassword(context);

                      if (result && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              LocalizationService.translate(
                                'password_updated_successfully',
                              ),
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );
                        context.pop();
                      }
                    },
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: passwordUpdateState.isLoading
                      ? ColorConst.btnBgColor.withValues(alpha: 0.6)
                      : ColorConst.btnBgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: passwordUpdateState.isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        )
                      : Text(
                          LocalizationService.translate('confirm'),
                          style: size18W700(
                            textColor: Colors.white,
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

  Widget _buildPasswordField({
    required String hintText,
    required void Function(String) onChanged,
    bool hasError = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          obscureText: true,
          onChanged: onChanged,
          style: size14W700(
            textColor: Colors.white,
            lineHeight: 1.28,
            letterSpacing: 0.2,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
            ),
            hintText: hintText,
            hintStyle: size14W400(
              textColor: ColorConst.labelColor,
              lineHeight: 1.28,
              letterSpacing: 0.2,
            ),
            filled: true,
            fillColor: Colors.transparent,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError ? Colors.red.shade400 : ColorConst.lineBgColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color:
                    hasError ? Colors.red.shade400 : ColorConst.gradientColor1,
              ),
            ),
            suffixIcon: hasError
                ? Icon(Icons.error_outline, color: Colors.red.shade400)
                : null,
          ),
        ),
        if (hasError && errorText != null && errorText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 12),
            child: Text(
              errorText,
              style: TextStyle(
                color: Colors.red.shade400,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}
