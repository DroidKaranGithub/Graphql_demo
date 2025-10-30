import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/features/account_edit_page/account_edit_viewmodel.dart';
import 'package:flutter_avatar_connex/features/setttings_page/settings_page_widget/account_edit_avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_helper.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/min_length_text_input_formatter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class AccountEditPage extends ConsumerWidget {
  const AccountEditPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountEditViewModel =
        ref.watch(accountEditViewModelProvider.notifier);
    final accountEditState = ref.watch(accountEditViewModelProvider);
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
          semanticsLabel: LocalizationService.translate(
            'account_info',
          ),
          LocalizationService.translate(
            'account_info',
          ),
          style: size18W700(
            textColor: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
      ),
      body: Padding(
         padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () async {
                            final source = await showPickImageSheet(context);
                            if (source == null) return;
                            final xfile = await ImagePicker().pickImage(
                              source: source,
                              maxWidth: 1600,
                              maxHeight: 1600,
                              imageQuality: 90,
                            );
                            if (xfile != null && context.mounted) {
                              accountEditViewModel.setProfileImage(
                                xfile.path,
                                context,
                              );
                            }
                          },
                          child: Stack(
                            children: [
                              AccountEditAvatarBorder(
                                height: 80,
                                width: 80,
                                imageUrl: accountEditState.profileImagePath,
                              ),
                              Positioned(
                                top: 24,
                                bottom: 24,
                                left: 24,
                                right: 24,
                                child: SvgPicture.asset(
                                  semanticsLabel: LocalizationService.translate(
                                    'add_photo_icon',
                                  ),
                                  ImageConst.addAPhotoIcon,
                                ),
                              ),
                              if (accountEditState.isLoading)
                                Container(
                                  color: Colors.transparent,
                                  width: 80,
                                  height: 80,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: ColorConst.gradientColor1,
                                    ),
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
                    Text(
                      semanticsLabel: LocalizationService.translate(
                        'Username',
                      ),
                      LocalizationService.translate(
                        'Username',
                      ),
                      style: size14W700(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    TextField(
                      readOnly: true,
                      controller: accountEditViewModel.userNameController,
                      style: size14W400(
                        textColor: ColorConst.labelColor,
                        lineHeight: 1.28,
                        letterSpacing: 0.2,
                      ),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        filled: true,
                        fillColor: Colors.transparent,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: ColorConst.gradientColor1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: ColorConst.gradientColor1,
                          ),
                        ),
                        suffixIcon: const Icon(
                          Icons.check_circle_outline,
                          color: ColorConst.gradientColor1,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text(
                      semanticsLabel: LocalizationService.translate(
                        'username_cannot_change',
                      ),
                      LocalizationService.translate(
                        'username_cannot_change',
                      ),
                      style: size14W400(
                        textColor: Colors.white.withValues(
                          alpha: 0.5,
                        ),
                        lineHeight: 1.29,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      semanticsLabel: LocalizationService.translate(
                        'display_name',
                      ),
                      LocalizationService.translate(
                        'display_name',
                      ),
                      style: size14W700(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _buildTextField(
                      isReadOnly: false,
                      value: accountEditState.displayName,
                      controller: accountEditViewModel.displayNameController,
                      onChanged: (value) => ref
                          .read(accountEditViewModelProvider.notifier)
                          .updateDisplayName(value),
                      hasError: accountEditState.hasDisplayNameValidationError,
                      errorText: accountEditState.displayNameError,
                      inputFormatters: [
                        // limit to 0-50 characters
                        MinLengthTextInputFormatter(0),
                        LengthLimitingTextInputFormatter(50),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      semanticsLabel: LocalizationService.translate(
                        'email',
                      ),
                      LocalizationService.translate(
                        'email',
                      ),
                      style: size14W700(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _buildTextField(
                      isReadOnly: true,
                      value: accountEditState.email,
                      controller: accountEditViewModel.emailNameController,
                      onChanged: (value) => ref
                          .read(accountEditViewModelProvider.notifier)
                          .updateEmail(value),
                      hasError: accountEditState.hasEmailValidationError,
                      errorText: accountEditState.emailError,
                      inputFormatters: [
                        // limit to 5-254 characters
                        MinLengthTextInputFormatter(5),
                        LengthLimitingTextInputFormatter(254),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      semanticsLabel: LocalizationService.translate(
                        'phone_number',
                      ),
                      LocalizationService.translate(
                        'phone_number',
                      ),
                      style: size14W700(
                        textColor: Colors.white,
                        lineHeight: 1.29,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _buildTextField(
                      isReadOnly: false,
                      value: accountEditState.phoneNumber,
                      controller:
                          accountEditViewModel.phoneNumberNameController,
                      onChanged: (value) => ref
                          .read(accountEditViewModelProvider.notifier)
                          .updatePhoneNumber(value),
                      hasError: accountEditState.hasPhoneNumberValidationError,
                      errorText: accountEditState.phoneNumberError,
                      inputFormatters: [
                        // limit to 7 - 15 characters
                        MinLengthTextInputFormatter(7),
                        LengthLimitingTextInputFormatter(15),
                      ],
                    ),
                    // const Spacer(),
                  ],
                ),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: accountEditState.isLoading
                  ? null
                  : () async {
                      final viewModel =
                          ref.read(accountEditViewModelProvider.notifier);
                      final result = await viewModel.saveAccountInfo(context);
        
                      if (result && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            content: Text(
                              LocalizationService.translate(
                                'account_updated_successfully',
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
                  color: accountEditState.isLoading
                      ? ColorConst.btnBgColor.withValues(alpha: 0.6)
                      : ColorConst.btnBgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: accountEditState.isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        )
                      : Text(
                          semanticsLabel: LocalizationService.translate(
                            'confirm',
                          ),
                          LocalizationService.translate(
                            'confirm',
                          ),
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

  Widget _buildTextField({
    required bool isReadOnly,
    required String value,
    required TextEditingController controller,
    required void Function(String) onChanged,
    bool hasError = false,
    String? errorText,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          readOnly: isReadOnly,
          inputFormatters: inputFormatters,
          controller: controller,
          onChanged: onChanged,
          style: size14W400(
            textColor: Colors.white,
            lineHeight: 1.28,
            letterSpacing: 0.2,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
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
