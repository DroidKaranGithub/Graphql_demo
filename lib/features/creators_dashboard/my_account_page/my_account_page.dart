import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/creators_dashboard_custom_app_bar.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/my_account_page/my_account_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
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

class MyAccountPage extends ConsumerStatefulWidget {
  const MyAccountPage({super.key});
  @override
  ConsumerState<MyAccountPage> createState() => _MyAccountPageState();
}

class _MyAccountPageState extends ConsumerState<MyAccountPage> {
  @override
  void initState() {
    super.initState();
    // run once after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(myAccountPageViewModelProvider.notifier).getInfluencerByUserId();
    });
  }

  @override
  Widget build(BuildContext context) {
    final myAccountViewModel =
        ref.watch(myAccountPageViewModelProvider.notifier);
    final state = ref.watch(myAccountPageViewModelProvider);

    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          body: SafeArea(
            child: Column(
              children: [
                const CreatorsDashboardCutsomAppBarWidget(),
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
                          'my_account_text_logo',
                        ),
                        ImageConst.myAccountLogo,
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
                                'Profile Info',
                                style: size32W600(
                                  textColor: Colors.white,
                                  lineHeight: 1.5,
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onTap: () async {
                                      final source =
                                          await showPickImageSheet(context);
                                      if (source == null) return;
                                      final xfile =
                                          await ImagePicker().pickImage(
                                        source: source,
                                        maxWidth: 1600,
                                        maxHeight: 1600,
                                        imageQuality: 90,
                                      );
                                      if (xfile != null && context.mounted) {
                                        myAccountViewModel.setProfileImage(
                                          xfile.path,
                                          context,
                                        );
                                      }
                                    },
                                    child: Stack(
                                      children: [
                                        GradientBorderAvatar(
                                          height: 80,
                                          width: 80,
                                          imageUrl: myAccountViewModel
                                                  .loginUserData
                                                  ?.profileImagePath ??
                                              '',
                                        ),
                                        Positioned(
                                          top: 24,
                                          bottom: 24,
                                          left: 24,
                                          right: 24,
                                          child: SvgPicture.asset(
                                            semanticsLabel:
                                                LocalizationService.translate(
                                              'add_photo_icon',
                                            ),
                                            ImageConst.addAPhotoIcon,
                                          ),
                                        ),
                                        if (state.isImageLoading)
                                          Container(
                                            color: Colors.transparent,
                                            width: 80,
                                            height: 80,
                                            child: const Center(
                                              child: CircularProgressIndicator(
                                                color:
                                                    ColorConst.gradientColor1,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  // GradientBorderAvatar(
                                  //   height: 80,
                                  //   width: 80,
                                  //   imageUrl: userViewModel?.
                                  // profileImagePath,
                                  // ),
                                ],
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                'Username',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              TextField(
                                readOnly: true,
                                controller:
                                    myAccountViewModel.userNameController,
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
                                'Your username cannot be changed.',
                                style: size14W400(
                                  textColor: Colors.white.withValues(
                                    alpha: 0.5,
                                  ),
                                  lineHeight: 1.29,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                'Display Name',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              //Display name
                              _buildTextField(
                                isReadOnly: false,
                                enableInteractiveSelection: true,
                                value: state.displayName,
                                controller:
                                    myAccountViewModel.displayNameController,
                                maxLines: 1,
                                onChanged: (value) => {
                                  ref
                                      .read(
                                        myAccountPageViewModelProvider.notifier,
                                      )
                                      .updateDisplayName(value),
                                },
                                hasError: state.hasDisplayNameValidationError,
                                errorText: state.displayNameError,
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
                                'Bio',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              // BIO
                              _buildTextField(
                                isReadOnly: false,
                                value: state.bio,
                                controller: myAccountViewModel.bioController,
                                enableInteractiveSelection: true,
                                maxLines: 8,
                                onChanged: (value) => {
                                  ref
                                      .read(
                                        myAccountPageViewModelProvider.notifier,
                                      )
                                      .updateBio(value),
                                },
                                hasError: state.hasBioValidationError,
                                errorText: state.bioError,
                                inputFormatters: [
                                  // limit to 0-1500 characters
                                  MinLengthTextInputFormatter(0),
                                  LengthLimitingTextInputFormatter(1500),
                                ],
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              Text(
                                'Profile Info',
                                style: size32W600(
                                  textColor: Colors.white,
                                  lineHeight: 1.5,
                                ),
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              Text(
                                'First Name',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              // First Name
                              _buildTextField(
                                isReadOnly: false,
                                enableInteractiveSelection: true,
                                value: state.firstName,
                                controller:
                                    myAccountViewModel.firstNameController,
                                maxLines: 1,
                                onChanged: (value) => {
                                  ref
                                      .read(
                                        myAccountPageViewModelProvider.notifier,
                                      )
                                      .updateFirstName(value),
                                },
                                hasError: state.hasFirstNameValidationError,
                                errorText: state.firstNameError,
                                inputFormatters: [
                                  // limit to 2-50 characters
                                  MinLengthTextInputFormatter(0),
                                  LengthLimitingTextInputFormatter(50),
                                ],
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                'Last Name',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              // Last Name
                              _buildTextField(
                                isReadOnly: false,
                                enableInteractiveSelection: true,
                                controller:
                                    myAccountViewModel.lastNameController,
                                value: state.lastName,
                                maxLines: 1,
                                onChanged: (value) => {
                                  ref
                                      .read(
                                        myAccountPageViewModelProvider.notifier,
                                      )
                                      .updateLastName(value),
                                },
                                hasError: state.hasLastNameValidationError,
                                errorText: state.lastNameError,
                                inputFormatters: [
                                  // limit to 2-50 characters
                                  MinLengthTextInputFormatter(0),
                                  LengthLimitingTextInputFormatter(50),
                                ],
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                'Email',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              //Email
                              _buildTextField(
                                isReadOnly: true,
                                maxLines: 1,
                                enableInteractiveSelection: false,
                                controller: myAccountViewModel.emailController,
                                value:
                                    myAccountViewModel.loginUserData?.email ??
                                        '',
                                onChanged: (value) {
                                  // ref
                                  //     .read(myAccountPageViewModelProvider.
                                  // notifier)
                                  //     .updateEmail(value);
                                },
                                hasError: state.hasEmailValidationError,
                                errorText: state.emailError,
                                inputFormatters: [
                                  // limit to 5-254 characters
                                  MinLengthTextInputFormatter(0),
                                  LengthLimitingTextInputFormatter(254),
                                ],
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                'Phone Number',
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              // Phone Number
                              _buildTextField(
                                maxLines: 1,
                                isReadOnly: true,
                                enableInteractiveSelection: false,
                                controller: myAccountViewModel.phoneController,
                                value: state.phoneNumber,
                                onChanged: (value) {
                                  //  ref
                                  //   .read(myAccountPageViewModelProvider.
                                  // notifier)
                                  //   .updatePhoneNumber(value);
                                },
                                hasError: state.hasPhoneNumberValidationError,
                                errorText: state.phoneNumberError,
                                inputFormatters: [
                                  // limit to 7 - 15 characters
                                  MinLengthTextInputFormatter(7),
                                  LengthLimitingTextInputFormatter(15),
                                ],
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
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Cancel',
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
                                      onTap: () async {
                                        await ref
                                            .read(
                                              myAccountPageViewModelProvider
                                                  .notifier,
                                            )
                                            .saveAccountInfo(
                                              context,
                                            );

                                        // if (result && context.mounted) {
                                        //   ScaffoldMessenger.of(context)
                                        //       .showSnackBar(
                                        //     SnackBar(
                                        //       behavior:
                                        //           SnackBarBehavior.floating,
                                        //       content: Text(
                                        //         LocalizationService
                                        // .translate(
                                        //           'account_updated_
                                        // successfully',
                                        //         ),
                                        //       ),
                                        //       backgroundColor: Colors.green,
                                        //     ),
                                        //   );
                                        //   context.pop();
                                        // }
                                      },
                                      child: Container(
                                        width: double.infinity,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          color: ColorConst.btnBgColor,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          gradient: const LinearGradient(
                                            colors: [
                                              ColorConst.gradientColor1,
                                              ColorConst.gradientColor2,
                                            ],
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Update',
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
        ),
        if (state.isProfileLoading)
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
    required bool isReadOnly,
    required String value,
    required TextEditingController controller,
    required int maxLines,
    required bool enableInteractiveSelection,
    required void Function(String) onChanged,
    bool hasError = false,
    String? errorText,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          enableInteractiveSelection:
              enableInteractiveSelection, // <- disables long-press menu
          maxLines: maxLines,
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
