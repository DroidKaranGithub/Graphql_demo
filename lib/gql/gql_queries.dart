class GraphQlQueries {
  static const String categoriesField = 'getCategories';
  static const String categoriesFetch = '''
  query GetCategories {
    $categoriesField {
      name
      description
      id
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
}
