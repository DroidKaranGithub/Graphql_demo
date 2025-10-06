class GraphQlNotificationQueries {
  static const notificationListField = 'getNotificationList';
  static const String notificationListFetch = '''
query GetNotificationList(\$notificationType: [String!], \$limit: Float, \$offset: Float) {
  $notificationListField(notificationType: \$notificationType, limit: \$limit, offset: \$offset) {
    notifications {
      id
      title
      message
      createdAt
      eventType
      eventId
      eventName
      timePeriod
      readStatus
    }
  }
}''';

  static const String markAllNotificationsAsReadFetch = '''
mutation Mutation {
  markAllNotificationsAsRead
}''';
}
