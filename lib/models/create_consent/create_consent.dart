import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_consent.freezed.dart';
part 'create_consent.g.dart';

@freezed
class CreateConsent with _$CreateConsent {
  const factory CreateConsent({
    required CreateConsentData createConsent,
  }) = _CreateConsent;

  factory CreateConsent.fromJson(Map<String, dynamic> json) =>
      _$CreateConsentFromJson(json);
}

@freezed
class CreateConsentData with _$CreateConsentData {
  const factory CreateConsentData({
    required String consentId,
    required String consentText,
    required String message,
  }) = _CreateConsentData;

  factory CreateConsentData.fromJson(Map<String, dynamic> json) =>
      _$CreateConsentDataFromJson(json);
}
