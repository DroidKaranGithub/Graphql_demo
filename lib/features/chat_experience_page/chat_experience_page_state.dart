class ChatExperienceState {
  const ChatExperienceState({
    this.selectedIndex = 1,
    this.chatExperience = 'TEXT',
    this.isLoading = false,
  });
  final int selectedIndex;
  final String chatExperience;
  final bool isLoading;

  ChatExperienceState copyWith({
    int? selectedIndex,
    String? chatExperience,
    bool? isLoading,
  }) {
    return ChatExperienceState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      chatExperience: chatExperience ?? this.chatExperience,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
