class SelectInterestsState {
  const SelectInterestsState({
    this.selectedInterests = const [],
  });

  final List<String> selectedInterests;

  bool isInterestSelected(String interest) {
    return selectedInterests.contains(interest);
  }

  SelectInterestsState copyWith({
    List<String>? selectedInterests,
  }) {
    return SelectInterestsState(
      selectedInterests: selectedInterests ?? this.selectedInterests,
    );
  }
}
