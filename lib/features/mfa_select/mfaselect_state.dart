class MFASelectState {
  const MFASelectState({
    this.selectedMethod = '',
    this.email = 'day***@email.com',
    this.phone = '*** ** 4789',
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
