class UserProfile {

  UserProfile({
    required this.loginId,
    required this.phone,
    required this.name,
    required this.email,
    required this.userId,
    required this.verifiedEmail,
    required this.verifiedPhone,
    required this.picture,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>;
    final loginIds = user['loginIds'] as List<dynamic>;
    
    return UserProfile(
      loginId: loginIds.isNotEmpty ? loginIds[0] as String : '',
      phone: user['phone'] as String? ?? '',
      name: user['name'] as String? ?? '',
      email: user['email'] as String? ?? '',
      userId: user['userId'] as String? ?? '',
      verifiedEmail: user['verifiedEmail'] as bool? ?? false,
      verifiedPhone: user['verifiedPhone'] as bool? ?? false,
      picture: user['picture'] as String? ?? '',
    );
  }
  final String loginId;
  final String phone;
  final String name;
  final String email;
  final String userId;
  final bool verifiedEmail;
  final bool verifiedPhone;
  final String picture;

  // Create a method to mask sensitive information for display
  String get maskedLoginId {
    if (loginId.isEmpty) return '';
    if (loginId.contains('@')) {
      // Email masking
      final parts = loginId.split('@');
      if (parts[0].length <= 3) {
        return '${parts[0]}***@${_maskDomain(parts[1])}';
      }
      return '${parts[0].substring(0, 3)}*******@${_maskDomain(parts[1])}';
    } else {
      // Phone masking (assuming it's a phone if not an email)
      if (loginId.length <= 4) return loginId;
      return '''
${loginId.substring(0, 3)}***${loginId.substring(loginId.length - 4)}''';
    }
  }

  String get maskedPhone {
    if (phone.isEmpty) return '';
    if (phone.length <= 4) return phone;
    return '${phone.substring(0, 4)}***${phone.substring(phone.length - 4)}';
  }

  // Helper method to mask domain part of email
  String _maskDomain(String domain) {
    final parts = domain.split('.');
    if (parts.length < 2) return domain;
    if (parts[0].length <= 2) {
      return '${parts[0]}**.${parts.last}';
    }
    return '${parts[0].substring(0, 3)}**.${parts.last}';
  }
}
