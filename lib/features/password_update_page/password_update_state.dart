class PasswordUpdateState {
  const PasswordUpdateState({
    this.currentPassword = '',
    this.newPassword = '',
    this.confirmPassword = '',
    this.isLoading = false,
    this.currentPasswordError = '',
    this.newPasswordError = '',
    this.confirmPasswordError = '',
  });

  final String currentPassword;
  final String newPassword;
  final String confirmPassword;
  final bool isLoading;
  final String currentPasswordError;
  final String newPasswordError;
  final String confirmPasswordError;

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
  }) {
    return PasswordUpdateState(
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isLoading: isLoading ?? this.isLoading,
      currentPasswordError: currentPasswordError ?? this.currentPasswordError,
      newPasswordError: newPasswordError ?? this.newPasswordError,
      confirmPasswordError: confirmPasswordError ?? this.confirmPasswordError,
    );
  }
}
