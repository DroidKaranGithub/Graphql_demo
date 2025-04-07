class MFASelectState {
  const MFASelectState({
    this.selectedMethod = '',
    this.email = 'nat*******@gma**.com',
    this.phone = '+886***522741',
  });

  final String selectedMethod;
  final String email;
  final String phone;

  MFASelectState copyWith({
    String? selectedMethod,
    String? email,
    String? phone,
  }) {
    return MFASelectState(
      selectedMethod: selectedMethod ?? this.selectedMethod,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }
}
