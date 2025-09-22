class SelectAccountRoleState {
  const SelectAccountRoleState({
    this.title = '',
    this.isLoading = false,
  });

  final String? title;
  final bool isLoading;

  SelectAccountRoleState copyWith({
    String? title,
    bool? isLoading,
  }) {
    return SelectAccountRoleState(
      title: title ?? this.title,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
