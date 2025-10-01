import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/password_update_page/password_update_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PasswordUpdatePage extends ConsumerWidget {
  const PasswordUpdatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final passwordUpdateState = ref.watch(passwordUpdateViewModelProvider);
    return Stack(
      children: [
        Scaffold(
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
                  hintText:
                      LocalizationService.translate('enter_current_password'),
                  onChanged: (value) => ref
                      .read(passwordUpdateViewModelProvider.notifier)
                      .updateCurrentPassword(value),
                  hasError:
                      passwordUpdateState.hasCurrentPasswordValidationError,
                  errorText: passwordUpdateState.currentPasswordError,
                  isShow: passwordUpdateState.showCurrentPassword,
                  onPasswordShowHide: () {
                    ref
                        .read(passwordUpdateViewModelProvider.notifier)
                        .showCurrentPassword(
                          isVisible: !passwordUpdateState.showCurrentPassword,
                        );
                  },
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
                  hintText:
                      LocalizationService.translate('at_least_8_character'),
                  onChanged: (value) => ref
                      .read(passwordUpdateViewModelProvider.notifier)
                      .updateNewPassword(value),
                  hasError: passwordUpdateState.hasNewPasswordValidationError,
                  errorText: passwordUpdateState.newPasswordError,
                  isShow: passwordUpdateState.showNewPassword,
                  onPasswordShowHide: () {
                    ref
                        .read(passwordUpdateViewModelProvider.notifier)
                        .showNewPassword(
                          isVisible: !passwordUpdateState.showNewPassword,
                        );
                  },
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
                  hintText:
                      LocalizationService.translate('at_least_8_character'),
                  onChanged: (value) => ref
                      .read(passwordUpdateViewModelProvider.notifier)
                      .updateConfirmPassword(value),
                  hasError:
                      passwordUpdateState.hasConfirmPasswordValidationError,
                  errorText: passwordUpdateState.confirmPasswordError,
                  isShow: passwordUpdateState.showConfirmPassword,
                  onPasswordShowHide: () {
                    ref
                        .read(passwordUpdateViewModelProvider.notifier)
                        .showConfirmPassword(
                          isVisible: !passwordUpdateState.showConfirmPassword,
                        );
                  },
                ),
                const Spacer(),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: passwordUpdateState.isLoading
                      ? null
                      : () async {
                          final viewModel = ref
                              .read(passwordUpdateViewModelProvider.notifier);
                          await viewModel.updatePassword(context);

                          // if (result && context.mounted) {
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     SnackBar(
                          //       behavior: SnackBarBehavior.floating,
                          //       content: Text(
                          //         LocalizationService.translate(
                          //           'password_updated_successfully',
                          //         ),
                          //       ),
                          //       backgroundColor: Colors.green,
                          //     ),
                          //   );
                          // }
                        },
                  child: Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: passwordUpdateState.currentPassword.isNotEmpty &&
                              passwordUpdateState.newPassword.isNotEmpty &&
                              passwordUpdateState.confirmPassword.isNotEmpty
                          ? ColorConst.gradientColor1
                          : ColorConst.btnBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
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
        ),
        if (passwordUpdateState.isLoading)
          Container(
            color: Colors.transparent,
            height: double.infinity,
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPasswordField({
    required String hintText,
    required void Function(String) onChanged,
    required VoidCallback onPasswordShowHide,
    bool hasError = false,
    bool isShow = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          obscureText: !isShow,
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
            // suffixIcon: hasError
            //     ? Icon(Icons.error_outline, color: Colors.red.shade400)
            //     : null,
            suffixIcon: IconButton(
              icon: Icon(
                isShow ? Icons.visibility_off : Icons.visibility,
                color: Colors.white,
              ),
              onPressed: onPasswordShowHide,
            ),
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
