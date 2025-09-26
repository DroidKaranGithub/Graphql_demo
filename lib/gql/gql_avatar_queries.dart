class GraphQlAvatarQueries {
  static const String createConsentField = 'createConsent';
  static const String createConsentFetch = r'''
mutation Mutation($input: CreateConsentInput!) {
  createConsent(input: $input) {
    consentId
    consentText
    message
  }
}''';
}
