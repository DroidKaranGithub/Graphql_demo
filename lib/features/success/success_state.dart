class SuccessState {

  const SuccessState({this.message = ''});
  final String message;

  SuccessState copyWith({String? message}) {
    return SuccessState(
      message: message ?? this.message,
    );
  }
}
