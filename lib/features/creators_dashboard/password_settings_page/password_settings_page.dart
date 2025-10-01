import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/password_update_page/password_update_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PasswordSettingsPage extends ConsumerWidget {
  const PasswordSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final passwordUpdateState = ref.watch(passwordUpdateViewModelProvider);
    return Stack(
      children: [
        Scaffold(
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
                        ImageConst.newIvatarIcons,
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
                          'password_text_logo',
                        ),
                        ImageConst.changePasswordLogo,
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
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        hintText: LocalizationService.translate(
                            'enter_current_password',),
                        onChanged: (value) => ref
                            .read(passwordUpdateViewModelProvider.notifier)
                            .updateCurrentPassword(value),
                        hasError: passwordUpdateState
                            .hasCurrentPasswordValidationError,
                        errorText: passwordUpdateState.currentPasswordError,
                        isShow: passwordUpdateState.showCurrentPassword,
                        onPasswordShowHide: () {
                          ref
                              .read(passwordUpdateViewModelProvider.notifier)
                              .showCurrentPassword(
                                isVisible:
                                    !passwordUpdateState.showCurrentPassword,
                              );
                        },
                      ),
                      const SizedBox(
                        height: 20,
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
                        hintText: LocalizationService.translate(
                            'at_least_8_character',),
                        onChanged: (value) => ref
                            .read(passwordUpdateViewModelProvider.notifier)
                            .updateNewPassword(value),
                        hasError:
                            passwordUpdateState.hasNewPasswordValidationError,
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
                        height: 20,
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
                        hintText: LocalizationService.translate(
                            'at_least_8_character',),
                        onChanged: (value) => ref
                            .read(passwordUpdateViewModelProvider.notifier)
                            .updateConfirmPassword(value),
                        hasError: passwordUpdateState
                            .hasConfirmPasswordValidationError,
                        errorText: passwordUpdateState.confirmPasswordError,
                        isShow: passwordUpdateState.showConfirmPassword,
                        onPasswordShowHide: () {
                          ref
                              .read(passwordUpdateViewModelProvider.notifier)
                              .showConfirmPassword(
                                isVisible:
                                    !passwordUpdateState.showConfirmPassword,
                              );
                        },
                      ),
                    ],
                  ),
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
                        },
                  child: Container(
                    height: 50,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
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
                        'Update Settings',
                        style: size18W700(
                          textColor: passwordUpdateState
                                      .currentPassword.isNotEmpty &&
                                  passwordUpdateState.newPassword.isNotEmpty &&
                                  passwordUpdateState.confirmPassword.isNotEmpty
                              ? Colors.white
                              : Colors.white30,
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



// Expanded(
            //   child: SingleChildScrollView(
            //     child: Column(
            //       children: [
            //         const SizedBox(
            //           height: 5,
            //         ),
            //         Padding(
            //           padding: const EdgeInsets.symmetric(
            //             horizontal: 8,
            //           ),
            //           child: Column(
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             children: [
            //               Text(
            //                 'Update Password',
            //                 style: size32W600(
            //                   textColor: Colors.white,
            //                   lineHeight: 1.5,
            //                 ),
            //               ),
            //               const SizedBox(
            //                 height: 20,
            //               ),
            //               Text(
            //                 'Current Password',
            //                 style: size14W700(
            //                   textColor: Colors.white,
            //                   lineHeight: 1.29,
            //                 ),
            //               ),
            //               const SizedBox(
            //                 height: 5,
            //               ),
            //               TextField(
            //                 obscureText: true,
            //                 obscuringCharacter: '●',
            //                 controller: TextEditingController(
            //                   text: '123456789',
            //                 ),
            //                 style: size20W500(
            //                   textColor: Colors.white,
            //                   lineHeight: 1.28,
            //                   letterSpacing: 0.2,
            //                 ),
            //                 decoration: InputDecoration(
            //                   contentPadding: const EdgeInsets.symmetric(
            //                     vertical: 16,
            //                     horizontal: 12,
            //                   ),
            //                   filled: true,
            //                   fillColor: Colors.transparent,
            //                   enabledBorder: OutlineInputBorder(
            //                     borderRadius: BorderRadius.circular(12),
            //                     borderSide: const BorderSide(
            //                       color: ColorConst.lineBgColor,
            //                     ),
            //                   ),
            //                   focusedBorder: OutlineInputBorder(
            //                     borderRadius: BorderRadius.circular(12),
            //                     borderSide: const BorderSide(
            //                       color: ColorConst.gradientColor1,
            //                     ),
            //                   ),
            //                   suffixIcon: const Icon(
            //                     Icons.check_circle_outline,
            //                     color: ColorConst.gradientColor1,
            //                   ),
            //                 ),
            //               ),
            //               const SizedBox(
            //                 height: 20,
            //               ),
            //               Text(
            //                 'New Password',
            //                 style: size14W700(
            //                   textColor: Colors.white,
            //                   lineHeight: 1.29,
            //                 ),
            //               ),
            //               const SizedBox(
            //                 height: 5,
            //               ),
            //               TextField(
            //                 obscureText: true,
            //                 obscuringCharacter: '●',
            //                 controller: TextEditingController(
            //                   text: '123456789',
            //                 ),
            //                 style: size20W500(
            //                   textColor: Colors.white,
            //                   lineHeight: 1.28,
            //                   letterSpacing: 0.2,
            //                 ),
            //                 decoration: InputDecoration(
            //                   contentPadding: const EdgeInsets.symmetric(
            //                     vertical: 16,
            //                     horizontal: 12,
            //                   ),
            //                   filled: true,
            //                   fillColor: Colors.transparent,
            //                   enabledBorder: OutlineInputBorder(
            //                     borderRadius: BorderRadius.circular(12),
            //                     borderSide: const BorderSide(
            //                       color: ColorConst.lineBgColor,
            //                     ),
            //                   ),
            //                   focusedBorder: OutlineInputBorder(
            //                     borderRadius: BorderRadius.circular(12),
            //                     borderSide: const BorderSide(
            //                       color: ColorConst.gradientColor1,
            //                     ),
            //                   ),
            //                   suffixIcon: const Icon(
            //                     Icons.check_circle_outline,
            //                     color: ColorConst.gradientColor1,
            //                   ),
            //                 ),
            //               ),
            //               const SizedBox(
            //                 height: 20,
            //               ),
            //               Text(
            //                 'Confirm Password',
            //                 style: size14W700(
            //                   textColor: Colors.white,
            //                   lineHeight: 1.29,
            //                 ),
            //               ),
            //               const SizedBox(
            //                 height: 5,
            //               ),
            //               _buildPasswordField(
            //                 hintText: LocalizationService.translate(
            //                   'at_least_8_character',
            //                 ),
            //                 onChanged: (value) => ref
            //                     .read(passwordUpdateViewModelProvider
            // .notifier)
            //                     .updateNewPassword(value),
            //                 hasError: passwordUpdateState
            //                     .hasNewPasswordValidationError,
            //                 errorText: passwordUpdateState.newPasswordError,
            //                 isShow: passwordUpdateState.showNewPassword,
            //                 onPasswordShowHide: () {
            //                   ref
            //                       .read(
            //                           passwordUpdateViewModelProvider
            // .notifier)
            //                       .showNewPassword(
            //                         isVisible:
            //                             !passwordUpdateState.showNewPassword,
            //                       );
            //                 },
            //               ),
            //               TextField(
            //                 obscureText: true,
            //                 obscuringCharacter: '●',
            //                 controller: TextEditingController(
            //                   text: '123456789',
            //                 ),
            //                 style: size20W500(
            //                   textColor: Colors.white,
            //                   lineHeight: 1.28,
            //                   letterSpacing: 0.2,
            //                 ),
            //                 decoration: InputDecoration(
            //                   contentPadding: const EdgeInsets.symmetric(
            //                     vertical: 16,
            //                     horizontal: 12,
            //                   ),
            //                   filled: true,
            //                   fillColor: Colors.transparent,
            //                   enabledBorder: OutlineInputBorder(
            //                     borderRadius: BorderRadius.circular(12),
            //                     borderSide: const BorderSide(
            //                       color: ColorConst.lineBgColor,
            //                     ),
            //                   ),
            //                   focusedBorder: OutlineInputBorder(
            //                     borderRadius: BorderRadius.circular(12),
            //                     borderSide: const BorderSide(
            //                       color: ColorConst.gradientColor1,
            //                     ),
            //                   ),
            //                   suffixIcon: const Icon(
            //                     Icons.check_circle_outline,
            //                     color: ColorConst.gradientColor1,
            //                   ),
            //                 ),
            //               ),
            //               const SizedBox(
            //                 height: 50,
            //               ),
            //               Row(
            //                 children: [
            //                   Expanded(
            //                     child: GestureDetector(
            //                       behavior: HitTestBehavior.translucent,
            //                       onTap: () {
            //                         context.pop();
            //                       },
            //                       child: Container(
            //                         width: double.infinity,
            //                         height: 50,
            //                         decoration: BoxDecoration(
            //                           color: ColorConst.btnBgColor,
            //                           borderRadius: BorderRadius.circular(8),
            //                         ),
            //                         child: Center(
            //                           child: Text(
            //                             'Cancel',
            //                             style: size18W700(
            //                               textColor: Colors.white,
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ),
            //                   const SizedBox(
            //                     width: 10,
            //                   ),
            //                   Expanded(
            //                     child: GestureDetector(
            //                       behavior: HitTestBehavior.translucent,
            //                       onTap: () {},
            //                       child: Container(
            //                         width: double.infinity,
            //                         height: 50,
            //                         decoration: BoxDecoration(
            //                           color: ColorConst.btnBgColor,
            //                           borderRadius: BorderRadius.circular(8),
            //                           gradient: const LinearGradient(
            //                             colors: [
            //                               ColorConst.gradientColor1,
            //                               ColorConst.gradientColor2,
            //                             ],
            //                           ),
            //                         ),
            //                         child: Center(
            //                           child: Text(
            //                             'Update',
            //                             style: size18W700(
            //                               textColor: Colors.white,
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //             ],
            //           ),
            //         ),
            //         const BottomPartWidget(),
            //       ],
            //     ),
            //   ),
            // ),