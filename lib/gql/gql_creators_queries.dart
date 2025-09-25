class CreatorsGraphQlQueries {
  
  static const String getSubscriberCountAcrossAllPlansField =
      'getSubscriberCountAcrossAllPlans';
  static const String getSubscriberCountAcrossAllPlansFetch = '''
  query GetSubscriberCountAcrossAllPlans(\$influencerId: String!) {
  $getSubscriberCountAcrossAllPlansField(influencerId: \$influencerId) {
    totalSubscribers
  }
}
  ''';
}
