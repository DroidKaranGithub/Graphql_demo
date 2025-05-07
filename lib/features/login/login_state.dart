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
  });
  final String username;
  final String password;
  final bool isLoading;
  final LoginErrorType errorType;
  final String errorMessage;
  
  bool get hasPasswordError => errorType == LoginErrorType.passwordError;
  bool get isAccountLocked => errorType == LoginErrorType.accountLocked;
  bool get hasError => errorType != LoginErrorType.none;

  LoginState copyWith({
    String? username,
    String? password,
    bool? isLoading,
    LoginErrorType? errorType,
    String? errorMessage,
  }) {
    return LoginState(
      username: username ?? this.username,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      errorType: errorType ?? this.errorType,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
