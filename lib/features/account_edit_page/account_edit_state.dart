class AccountEditState {
  const AccountEditState({
    this.displayName = '',
    this.email = '',
    this.phoneNumber = '',
    this.isLoading = false,
    this.displayNameError = '',
    this.emailError = '',
    this.phoneNumberError = '',
  });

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
    String? displayName,
    String? email,
    String? phoneNumber,
    bool? isLoading,
    String? displayNameError,
    String? emailError,
    String? phoneNumberError,
  }) {
    return AccountEditState(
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
