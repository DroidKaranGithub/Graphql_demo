class ChatExperienceState {
  const ChatExperienceState({
    this.selectedIndex = 1,
  });
  final int selectedIndex;

  ChatExperienceState copyWith({
    int? selectedIndex,
  }) {
    return ChatExperienceState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}
