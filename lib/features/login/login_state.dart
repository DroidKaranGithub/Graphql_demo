import 'package:flutter/foundation.dart';

enum LoginErrorType {
  none,
  passwordError,
  accountLocked,
}

@immutable
class LoginState {
  
  const LoginState({
    this.username = '',
    this.password = '',
    this.isLoading = false,
    this.errorType = LoginErrorType.none,
    this.errorMessage = '',
    this.usernameError = '',
    this.passwordError = '',
  });
  final String username;
  final String password;
  final bool isLoading;
  final LoginErrorType errorType;
  final String errorMessage;
  final String usernameError;
  final String passwordError;
  
  bool get hasPasswordError => errorType == LoginErrorType.passwordError;
  bool get isAccountLocked => errorType == LoginErrorType.accountLocked;
  bool get hasError => errorType != LoginErrorType.none;
  bool get hasUsernameValidationError => usernameError.isNotEmpty;
  bool get hasPasswordValidationError => passwordError.isNotEmpty;

  LoginState copyWith({
    String? username,
    String? password,
    bool? isLoading,
    LoginErrorType? errorType,
    String? errorMessage,
    String? usernameError,
    String? passwordError,
  }) {
    return LoginState(
      username: username ?? this.username,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      errorType: errorType ?? this.errorType,
      errorMessage: errorMessage ?? this.errorMessage,
      usernameError: usernameError ?? this.usernameError,
      passwordError: passwordError ?? this.passwordError,
    );
  }
}
