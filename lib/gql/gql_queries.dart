class GraphQlQueries {
  static const String categoriesField = 'getCategories';
  static const String categoriesFetch = '''
  query GetCategories {
    $categoriesField {
     id
    icon
    displayName
    description
    updatedAt
    name
    base64Icon
    createdAt
    cms_category_id
    active
    }
  }
  ''';

  static const notificationListField = 'getNotificationList';
  static const String notificationListFetch = '''
query GetNotificationList(\$limit: Float) {
  $notificationListField(limit: \$limit) {
    notifications {
      title
      timePeriod
      message
      id
      channelType
      createdAt
    }
  }
}''';

  static const String submitAccessibilityFeedbackField =
      'submitAccessibilityFeedback';
  static const String submitAccessibilityFeedback = '''
mutation SubmitAccessibilityFeedback(
  \$issueType: String!
  \$description: String!
  \$assistiveTechnology: String
  \$severity: String!
  \$deviceInfo: String!
  \$email: String
) {
  $submitAccessibilityFeedbackField(
    issueType: \$issueType
    description: \$description
    assistiveTechnology: \$assistiveTechnology
    severity: \$severity
    deviceInfo: \$deviceInfo
    email: \$email
  ) {
    success
    message
    ticketId
  }
}
''';

  static const String allinfluencerListFetch = 'getInfluencers';
  static const String allInfluencersListFetch = '''
query GetInfluencers {
  $allinfluencerListFetch {
    username
    userId
    updatedAt
    status
    profilePicture
    phoneNumber
    lastName
    isVerified
    id
    firstName
    displayName
    createdAt
    bio
    agencyId
  }
}''';

  static const String creditsListPlansField = 'listCreditPlans';
  static const String creditsListPlansFetch = '''
query ListCreditPlans {
  $creditsListPlansField {
    updatedAt
    trial
    stripeProductId
    starCount
    publishedAt
    price
    name
    isPublished
    id
    description
    credits
    createdAt
    active
  }
}''';
}
