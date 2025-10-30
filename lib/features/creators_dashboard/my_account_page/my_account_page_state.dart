import 'package:flutter_avatar_connex/features/creators_dashboard/graphql/queries/get_influencer_by_userId.graphql.dart';

class MyAccoountPageState {
  const MyAccoountPageState({
    this.isImageLoading = false,
    this.isProfileLoading = false,
    this.profileImagePath = '',
    this.displayName = '',
    this.email = '',
    this.phoneNumber = '',
    this.firstName = '',
    this.lastName = '',
    this.bio = '',
    this.displayNameError = '',
    this.emailError = '',
    this.phoneNumberError = '',
    this.firstNameError = '',
    this.lastNameError = '',
    this.bioError = '',
    this.influencerProfileData,
  });
  final bool isImageLoading;
  final bool isProfileLoading;
  final String profileImagePath;
  final String displayName;
  final String firstName;
  final String lastName;
  final String bio;
  final String email;
  final String phoneNumber;
  final String displayNameError;
  final String emailError;
  final String phoneNumberError;
  final String firstNameError;
  final String lastNameError;
  final String bioError;
  final Query$GetInfluencerByUserId$getInfluencerByUserId?
      influencerProfileData;

  bool get hasDisplayNameValidationError => displayNameError.isNotEmpty;
  bool get hasEmailValidationError => emailError.isNotEmpty;
  bool get hasPhoneNumberValidationError => phoneNumberError.isNotEmpty;
  bool get hasFirstNameValidationError => firstNameError.isNotEmpty;
  bool get hasLastNameValidationError => lastNameError.isNotEmpty;
  bool get hasBioValidationError => bioError.isNotEmpty;

  MyAccoountPageState copyWith({
    bool? isImageLoading,
    bool? isProfileLoading,
    String? profileImagePath,
    String? displayName,
    String? email,
    String? phoneNumber,
    String? firstName,
    String? lastName,
    String? bio,
    String? displayNameError,
    String? emailError,
    String? phoneNumberError,
    String? firstNameError,
    String? lastNameError,
    String? bioError,
    Query$GetInfluencerByUserId$getInfluencerByUserId? influencerProfileData,
  }) {
    return MyAccoountPageState(
      isImageLoading: isImageLoading ?? this.isImageLoading,
      isProfileLoading: isProfileLoading ?? this.isProfileLoading,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      bio: bio ?? this.bio,
      displayNameError: displayNameError ?? this.displayNameError,
      emailError: emailError ?? this.emailError,
      phoneNumberError: phoneNumberError ?? this.phoneNumberError,
      firstNameError: firstNameError ?? this.firstNameError,
      lastNameError: lastNameError ?? this.lastNameError,
      bioError: bioError ?? this.bioError,
      influencerProfileData:
          influencerProfileData ?? this.influencerProfileData,
    );
  }
}
