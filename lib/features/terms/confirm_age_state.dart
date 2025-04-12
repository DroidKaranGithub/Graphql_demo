import 'package:flutter/foundation.dart';

@immutable
class ConfirmAgeState {
  final bool isAgeConfirmed;

  const ConfirmAgeState({
    this.isAgeConfirmed = false,
  });

  ConfirmAgeState copyWith({
    bool? isAgeConfirmed,
  }) {
    return ConfirmAgeState(
      isAgeConfirmed: isAgeConfirmed ?? this.isAgeConfirmed,
    );
  }
}
