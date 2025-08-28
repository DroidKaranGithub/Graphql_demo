class SelectAccountRoleState {
  const SelectAccountRoleState({
    this.title = 'Fan',
  });

  final String? title;

  SelectAccountRoleState copyWith({
    String? title,
  }) {
    return SelectAccountRoleState(
      title: title ?? this.title,
    );
  }
}
