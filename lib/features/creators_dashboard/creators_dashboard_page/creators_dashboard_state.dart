class CreatorsDashboardState {
  const CreatorsDashboardState({
    this.isToggleUp = false,
  });
  final bool isToggleUp;

  CreatorsDashboardState copyWith({
    bool? isToggleUp,
  }) {
    return CreatorsDashboardState(
      isToggleUp: isToggleUp ?? this.isToggleUp,
    );
  }
}
