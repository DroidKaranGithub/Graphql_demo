import 'package:flutter/foundation.dart';

@immutable
class TermsState {

  const TermsState({
    this.isAgeConfirmed = false,
    this.isTermsAccepted = false,
  });
  final bool isAgeConfirmed;
  final bool isTermsAccepted;

  TermsState copyWith({
    bool? isAgeConfirmed,
    bool? isTermsAccepted,
  }) {
    return TermsState(
      isAgeConfirmed: isAgeConfirmed ?? this.isAgeConfirmed,
      isTermsAccepted: isTermsAccepted ?? this.isTermsAccepted,
    );
  }
}
