import 'package:flutter/foundation.dart';

@immutable
class ConfirmAgeState {

  const ConfirmAgeState({
    this.isAgeConfirmed = false,
  });
  final bool isAgeConfirmed;

  ConfirmAgeState copyWith({
    bool? isAgeConfirmed,
  }) {
    return ConfirmAgeState(
      isAgeConfirmed: isAgeConfirmed ?? this.isAgeConfirmed,
    );
  }
}
