class AccountEditState {
  const AccountEditState({
    this.userName = '',
    this.profileImagePath = '',
    this.displayName = '',
    this.email = '',
    this.phoneNumber = '',
    this.isLoading = false,
    this.displayNameError = '',
    this.emailError = '',
    this.phoneNumberError = '',
  });

  final String userName;
  final String profileImagePath;
  final String displayName;
  final String email;
  final String phoneNumber;
  final bool isLoading;
  final String displayNameError;
  final String emailError;
  final String phoneNumberError;

  bool get hasDisplayNameValidationError => displayNameError.isNotEmpty;
  bool get hasEmailValidationError => emailError.isNotEmpty;
  bool get hasPhoneNumberValidationError => phoneNumberError.isNotEmpty;

  AccountEditState copyWith({
    String? userName,
    String? profileImagePath,
    String? displayName,
    String? email,
    String? phoneNumber,
    bool? isLoading,
    String? displayNameError,
    String? emailError,
    String? phoneNumberError,
  }) {
    return AccountEditState(
      userName: userName ?? this.userName,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isLoading: isLoading ?? this.isLoading,
      displayNameError: displayNameError ?? this.displayNameError,
      emailError: emailError ?? this.emailError,
      phoneNumberError: phoneNumberError ?? this.phoneNumberError,
    );
  }
}
