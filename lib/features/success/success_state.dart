class SuccessState {
  final String message;

  const SuccessState({this.message = ''});

  SuccessState copyWith({String? message}) {
    return SuccessState(
      message: message ?? this.message,
    );
  }
}
