class DashBoardState {
  const DashBoardState({
    this.currentIndex = 0,
  });

  final int currentIndex;

  DashBoardState copyWith({
    int? currentIndex,
  }) {
    return DashBoardState(
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}
