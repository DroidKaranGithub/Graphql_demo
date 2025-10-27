import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/my_account_page/my_account_page_state.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final myAccountPageViewModelProvider =
    StateNotifierProvider<MyAccountPageViewmodel, MyAccoountPageState>((ref) {
  final graphQlService = ref.read(graphqlServiceProvider);
  return MyAccountPageViewmodel(
    graphQlService,
    ref,
  )..init();
});

class MyAccountPageViewmodel extends StateNotifier<MyAccoountPageState> {
  MyAccountPageViewmodel(
    this._graphQlService,
    this._ref,
  ) : super(const MyAccoountPageState());

  final GraphQLService _graphQlService;
  final Ref _ref;

  final userNameController = TextEditingController();
  final displayNameController = TextEditingController();
  final bioController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  Query$Me$me? loginUserData;
  Future<void> init() async {
    state = state.copyWith(
      isProfileLoading: true,
    );
    loginUserData = _ref.watch(userProvider);
    userNameController.text = loginUserData?.firstName ?? '';
    await getInfluencerByUserId();
  }

  // Validation methods
  String _validateDisplayName(String displayName) {
    if (displayName.trim().isEmpty) {
      return 'Display name is required';
    }
    if (displayName.trim().length < 2) {
      return 'Display name must be at least 2 characters';
    }
    if (displayName.trim().length > 50) {
      return 'Display name must be less than 50 characters';
    }
    return '';
  }

  String _validateBio(String bio) {
    if (bio.trim().isEmpty) {
      return 'Bio is required';
    }
    if (bio.trim().length < 50) {
      return 'Bio must be at least 50 characters';
    }
    if (bio.trim().length > 1500) {
      return 'Display name must be less than 1500 characters';
    }
    return '';
  }

  String _validateEmail(String email) {
    if (email.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(email.trim())) {
      return 'Please enter a valid email address';
    }
    return '';
  }

  String _validatePhoneNumber(String phoneNumber) {
    if (phoneNumber.trim().isEmpty) {
      return 'Phone number is required';
    }
    // Remove all non-digit characters for validation
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    if (digitsOnly.length < 7) {
      return 'Phone number must be at least 7 digits';
    }
    if (digitsOnly.length > 15) {
      return 'Phone number must be less than 15 digits';
    }
    return '';
  }

  // Validation methods
  String _validateFirstName(String firstName) {
    if (firstName.trim().isEmpty) {
      return 'First name is required';
    }
    if (firstName.trim().length < 2) {
      return 'First name must be at least 2 characters';
    }
    if (firstName.trim().length > 50) {
      return 'First name must be less than 50 characters';
    }
    return '';
  }

  String _validateLastName(String lastName) {
    if (lastName.trim().isEmpty) {
      return 'Last name is required';
    }
    if (lastName.trim().length < 2) {
      return 'Last name must be at least 2 characters';
    }
    if (lastName.trim().length > 50) {
      return 'Last name must be less than 50 characters';
    }
    return '';
  }

  void updateDisplayName(String displayName) {
    final displayNameError = _validateDisplayName(displayName);
    state = state.copyWith(
      displayName: displayName,
      displayNameError: displayNameError,
    );
  }

  void updateBio(String bio) {
    final bioError = _validateBio(bio);
    state = state.copyWith(
      bio: bio,
      bioError: bioError,
    );
  }

  void updateFirstName(String firstName) {
    final firstNameError = _validateFirstName(firstName);
    state = state.copyWith(
      firstName: firstName,
      firstNameError: firstNameError,
    );
  }

  void updateLastName(String lastName) {
    final lastNameError = _validateLastName(lastName);
    state = state.copyWith(
      lastName: lastName,
      lastNameError: lastNameError,
    );
  }

  void updateEmail(String email) {
    final emailError = _validateEmail(email);
    state = state.copyWith(
      email: email,
      emailError: emailError,
    );
  }

  void updatePhoneNumber(String phoneNumber) {
    final phoneNumberError = _validatePhoneNumber(phoneNumber);
    state = state.copyWith(
      phoneNumber: phoneNumber,
      phoneNumberError: phoneNumberError,
    );
  }

  Future<void> saveAccountInfo(BuildContext context) async {
    // Validate all fields before saving
    final displayNameError = _validateDisplayName(state.displayName);
    final bioError = _validateBio(state.bio);
    final firstNameError = _validateFirstName(state.firstName);
    final lastNameError = _validateLastName(state.lastName);
    // final emailError = _validateEmail(state.email);
    // final phoneNumberError = _validatePhoneNumber(state.phoneNumber);

    if (displayNameError.isNotEmpty ||
        firstNameError.isNotEmpty ||
        lastNameError.isNotEmpty ||
        bioError.isNotEmpty) {
      state = state.copyWith(
        displayNameError: displayNameError,
        firstNameError: firstNameError,
        lastNameError: lastNameError,
        bioError: bioError,
      );
    }

    await updateInfluencerUserProfile(context);
  }

  @override
  void dispose() {
    userNameController.dispose();
    displayNameController.dispose();
    bioController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void setProfileImage(String path, BuildContext context) {
    state = state.copyWith(profileImagePath: path);
    updateInfluencerUserProfileImage(context);
  }

  Future<bool> updateInfluencerUserProfileImage(BuildContext context) async {
    try {
      state = state.copyWith(isImageLoading: true);
      final updateProfileResonse = await _graphQlService.updateFanProfileImage(
        profileImagePath: state.profileImagePath,
      );
      if (updateProfileResonse.data.updateProfileImage.success == true) {
        AppLogger.info('VIEWMODEL RESPONSE DATA $updateProfileResonse');
        await _ref.read(userProvider.notifier).updateProfileImage(
              updateProfileResonse.data.updateProfileImage.imageUrl!,
            );
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green,
              duration: Duration(seconds: 3),
              content: Text(
                'Profile image updated successfully',
              ),
            ),
          );
        }
      } else {
        AppLogger.error('Update Profile Image failed', 'DESCOPE');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 3),
              content: Text(
                'Update profile image failed',
              ),
            ),
          );
        }
      }
      state = state.copyWith(isImageLoading: false);
      // For now, always return true for demo
      return true;
    } catch (e) {
      state = state.copyWith(isImageLoading: false);
      AppLogger.error('Update Profile Image error', 'USER', e);
      rethrow;
    }
  }

  Future<void> updateInfluencerUserProfile(BuildContext context) async {
    try {
      state = state.copyWith(isProfileLoading: true);
      // final refreshJwt = Descope.sessionManager.session?.refreshToken.jwt;
      // final emailId = Descope.sessionManager.session?.user.email;
      // // try {
      // //   final emailUpdate = await Descope.otp.updateEmail(
      // //     email: 'richard_borison5@yopmail.com',
      // //     loginId: emailId!,
      // //     refreshJwt: refreshJwt!,
      // //   );
      // //   debugPrint('Success initiating email update: $emailUpdate');
      // // } catch (e) {
      // //   debugPrint('Error initiating email update: $e');
      // //   rethrow;
      // // }
      final updateProfileResonse =
          await _graphQlService.updateInfluencerProfileApiCall(
        displayName: state.displayName,
        bio: state.bio,
        firstName: state.firstName,
        lastName: state.lastName,
      );
      AppLogger.info(
        'VIEWMODEL RESPONSE DATA ${updateProfileResonse['success']}',
      );

      if (updateProfileResonse['success'] == true) {
        state = state.copyWith(isProfileLoading: false);
        await getInfluencerByUserId();
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green,
              duration: Duration(seconds: 3),
              content: Text(
                'Influencer Profile updated successfully',
              ),
            ),
          );
          context.pop();
        }
      } else {
        AppLogger.error('Update profile failed', 'Influencer Account');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 3),
              content: Text(
                'Update Influencer Profile failed',
              ),
            ),
          );
        }
      }
    } catch (e) {
      state = state.copyWith(isProfileLoading: false);
      AppLogger.error('Update Profile Image error', 'USER', e);
      rethrow;
    } finally {
      state = state.copyWith(isProfileLoading: false);
    }
  }

  Future<void> getInfluencerByUserId() async {
    state = state.copyWith(
      isProfileLoading: true,
    );
    try {
      AppLogger.info('Fetching login user data…', 'USER');
      final userId = _ref.read(userProvider)?.id;
      final response =
          await _graphQlService.getInfluencerByUserIdApiCall(userId!);

      debugPrint(
        'View Model InfluencerByUserId loaded ----> $response',
      );
      state = state.copyWith(
        influencerProfileData: response,
        isProfileLoading: false,
      );
      if (response.getInfluencerByUserId != null) {
        initializeData(
          displayName: response.getInfluencerByUserId?.displayName ?? '',
          firstName: response.getInfluencerByUserId?.firstName ?? '',
          lastName: response.getInfluencerByUserId?.lastName ?? '',
          bio: response.getInfluencerByUserId?.bio ?? '',
        );
        displayNameController.text =
            response.getInfluencerByUserId?.displayName ?? '';
        firstNameController.text =
            response.getInfluencerByUserId?.firstName ?? '';
        lastNameController.text =
            response.getInfluencerByUserId?.lastName ?? '';
        bioController.text = response.getInfluencerByUserId?.bio ?? '';
      }
    } catch (e) {
      AppLogger.error('InfluencerByUserId error', 'USER', e);

      rethrow;
    } finally {
      state = state.copyWith(
        isProfileLoading: false,
      );
    }
  }

  void initializeData({
    required String displayName,
    required String firstName,
    required String lastName,
    required String bio,
  }) {
    state = state.copyWith(
      displayName: displayName,
      bio: bio,
      firstName: firstName,
      lastName: lastName,
    );
  }
}
