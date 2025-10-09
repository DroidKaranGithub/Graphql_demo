import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/features/setttings_page/settings_page_widget/account_edit_avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/signup/signup_viewmodel.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_helper.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/min_length_text_input_formatter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class SignUpNewPage extends ConsumerWidget {
  const SignUpNewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(signupViewModelProvider);
    final state = ref.read(signupViewModelProvider.notifier);

    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: ColorConst.appBgColor,
          appBar: AppBar(
            backgroundColor: ColorConst.appBgColor,
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: SvgPicture.asset(ImageConst.newAppBarIconLogo),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 20,
              horizontal: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 20,
                ),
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
                    if (xfile != null) {
                      state.setProfileImage(xfile.path);
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          const AccountEditAvatarBorder(height: 80, width: 80),
                          if (vm.profileImagePath != null &&
                              vm.profileImagePath!.isNotEmpty)
                            ClipOval(
                              child: Image.file(
                                File(vm.profileImagePath!),
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            )
                          else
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
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'First Name',
                  ),
                  'First Name',
                  style: size14W700(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                _buildTextField(
                  value: vm.firstName,
                  controller: state.firstNameController,
                  onChanged: state.updateFirstName,
                  hasError: vm.hasFirstNameValidationError,
                  errorText: vm.firstNameError,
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
                    'Last Name',
                  ),
                  'Last Name',
                  style: size14W700(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                _buildTextField(
                  value: vm.lastName,
                  controller: state.lastNameController,
                  onChanged: state.updateLastName,
                  hasError: vm.hasLastNameValidationError,
                  errorText: vm.lastNameError,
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
                    'Select categories',
                  ),
                  'Select categories',
                  style: size14W700(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                if (vm.isCaegoryLoading)
                  const Center(child: CircularProgressIndicator()),
                if (!vm.isCaegoryLoading &&
                    vm.categoryList?.getCategories != null &&
                    (vm.categoryList?.getCategories?.isNotEmpty ?? true))
                  Wrap(
                    spacing: 12,
                    runSpacing: 5,
                    children: vm.categoryList!.getCategories!.map((cat) {
                      return ChoiceChip(
                        showCheckmark: false,
                        backgroundColor: vm.selectedCategories != null &&
                                vm.selectedCategories!.contains(
                                  cat.id,
                                )
                            ? ColorConst.gradientColor1
                            : ColorConst.appBarBgColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: Colors.white.withValues(
                              alpha: 0.10,
                            ),
                          ),
                        ),
                        label: Text(cat.displayName ?? ''),
                        selected: vm.selectedCategories != null &&
                            vm.selectedCategories!.contains(
                              cat.id,
                            ),
                        selectedColor: ColorConst.gradientColor1,
                        labelStyle: size12W900(
                          textColor: vm.selectedCategories != null &&
                                  vm.selectedCategories!.contains(
                                    cat.id,
                                  )
                              ? Colors.white
                              : ColorConst.fontAppColor,
                          lineHeight: 1.33,
                          letterSpacing: 1.2,
                        ),
                        onSelected: (_) {
                          state.selectUnselectCat(
                            cat.id ?? '',
                          );
                        },
                      );
                    }).toList(),
                  ),
                const Spacer(),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    state.registerUser(context);
                  },
                  child: Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color:
                          // accountEditState.isLoading
                          //     ? ColorConst.btnBgColor.withValues(alpha: 0.6)
                          //     :
                          ColorConst.gradientColor1,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        semanticsLabel: LocalizationService.translate(
                          'Submit',
                        ),
                        'Submit',
                        style: size18W700(
                          textColor: Colors.white,
                        ),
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
        ),
        if (vm.isLoading)
          Container(
            color: Colors.transparent,
            width: double.infinity,
            height: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTextField({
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
