class TemplateState {
  const TemplateState({
    required this.count,
    this.isLoading = false,
  });

  final int count;
  final bool isLoading;

  TemplateState copyWith({
    int? count,
    bool? isLoading,
  }) {
    return TemplateState(
      count: count ?? this.count,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
