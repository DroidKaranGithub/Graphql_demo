class ExplorePageState {

  ExplorePageState({
    this.selectedCategoryIndex = 0,
  });
  final int selectedCategoryIndex;

  ExplorePageState copyWith({
    int? selectedCategoryIndex,
  }) {
    return ExplorePageState(
      selectedCategoryIndex: selectedCategoryIndex ?? this.selectedCategoryIndex,
    );
  }
}
