class GraphQlQueries {
  static const String categoriesField = 'getCategories';
  static const String categoriesFetch = '''
  query GetCategories {
    $categoriesField {
      name
      id
      icon
      displayName
      description
      cms_category_id
      base64Icon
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
query GetInfluencers(\$categories: [String]) {
  $allinfluencerListFetch(categories: \$categories) {
    agencyId
    bio
    categories {
      name
      id
      icon
      displayName
      description
      cms_category_id
      base64Icon
      active
    }
    createdAt
    displayImage
    displayName
    firstName
    id
    imageAssets {
      userId
      updatedAt
      imageUrl
      imageType
      id
      createdAt
      alt
    }
    isVerified
    is_liked
    lastName
    phoneNumber
    profilePicture
    socialMediaLinks {
      updatedAt
      platform
      linkOrHandler
      influencerId
      id
      createdAt
    }
    videoAssets {
      videoUrl
      videoType
      userId
      updatedAt
      id
      createdAt
    }
    username
    userId
    updatedAt
    status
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

  static const String stepOneUploadConsentVideoField =
      'stepOneUploadConsentVideo';
  static const String stepOneUploadConsentVideoFetch = '''
mutation StepOneUploadConsentVideo(\$influencerId: String, \$file: Upload) {
  $stepOneUploadConsentVideoField(influencerId: \$influencerId, file: \$file) {
    success
    message
    fileUrl
  }
}''';
}
