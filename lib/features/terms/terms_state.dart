import 'package:flutter/foundation.dart';

@immutable
class TermsState {
  final bool isAgeConfirmed;
  final bool isTermsAccepted;

  const TermsState({
    this.isAgeConfirmed = false,
    this.isTermsAccepted = false,
  });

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
