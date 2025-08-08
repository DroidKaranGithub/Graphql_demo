class SignupState {
  const SignupState({
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.isLoading = false,
    this.emailError = '',
    this.passwordError = '',
    this.confirmPasswordError = '',
  });

  final String email;
  final String password;
  final String confirmPassword;
  final bool isLoading;
  final String emailError;
  final String passwordError;
  final String confirmPasswordError;

  bool get hasEmailValidationError => emailError.isNotEmpty;
  bool get hasPasswordValidationError => passwordError.isNotEmpty;
  bool get hasConfirmPasswordValidationError => confirmPasswordError.isNotEmpty;

  SignupState copyWith({
    String? email,
    String? password,
    String? confirmPassword,
    bool? isLoading,
    String? emailError,
    String? passwordError,
    String? confirmPasswordError,
  }) {
    return SignupState(
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isLoading: isLoading ?? this.isLoading,
      emailError: emailError ?? this.emailError,
      passwordError: passwordError ?? this.passwordError,
      confirmPasswordError: confirmPasswordError ?? this.confirmPasswordError,
    );
  }
}
