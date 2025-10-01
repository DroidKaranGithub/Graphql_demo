class PasswordUpdateState {
  const PasswordUpdateState({
    this.currentPassword = '',
    this.newPassword = '',
    this.confirmPassword = '',
    this.isLoading = false,
    this.currentPasswordError = '',
    this.newPasswordError = '',
    this.confirmPasswordError = '',
    this.showCurrentPassword = false,
    this.showNewPassword = false,
    this.showConfirmPassword = false,
  });

  final String currentPassword;
  final String newPassword;
  final String confirmPassword;
  final bool isLoading;
  final String currentPasswordError;
  final String newPasswordError;
  final String confirmPasswordError;
  final bool showCurrentPassword;
  final bool showNewPassword;
  final bool showConfirmPassword;

  bool get hasCurrentPasswordValidationError => currentPasswordError.isNotEmpty;
  bool get hasNewPasswordValidationError => newPasswordError.isNotEmpty;
  bool get hasConfirmPasswordValidationError => confirmPasswordError.isNotEmpty;

  PasswordUpdateState copyWith({
    String? currentPassword,
    String? newPassword,
    String? confirmPassword,
    bool? isLoading,
    String? currentPasswordError,
    String? newPasswordError,
    String? confirmPasswordError,
    bool? showCurrentPassword,
    bool? showNewPassword,
    bool? showConfirmPassword,
  }) {
    return PasswordUpdateState(
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isLoading: isLoading ?? this.isLoading,
      currentPasswordError: currentPasswordError ?? this.currentPasswordError,
      newPasswordError: newPasswordError ?? this.newPasswordError,
      confirmPasswordError: confirmPasswordError ?? this.confirmPasswordError,
      showCurrentPassword: showCurrentPassword ?? this.showCurrentPassword,
      showNewPassword: showNewPassword ?? this.showNewPassword,
      showConfirmPassword: showConfirmPassword ?? this.showConfirmPassword,
    );
  }
}
