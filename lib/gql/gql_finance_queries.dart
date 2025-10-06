class GraphQlFinanceQueries {
  static const String listPaymentMethodField = 'ListPaymentMethods';
  static const String listPaymentMethodFetch = '''
query $listPaymentMethodField {
  listPaymentMethods {
    billingAddressCity
    billingAddressCountry
    billingAddressLine1
    billingAddressLine2
    billingAddressPostalCode
    billingAddressState
    billingEmail
    billingName
    billingPhone
    cardBrand
    cardCountry
    cardLast4
    createdAt
    customerId
    displayName
    id
    isActive
    isDefault
    stripePaymentMethodId
    updatedAt
    userId
  }
}''';

    // cardExpMonth
    // cardExpYear

  static const String initiateAddPaymentMethodField =
      'initiateAddPaymentMethod';
  static const String initiateAddPaymentMethodFetch = '''
mutation InitiateAddPaymentMethod {
  $initiateAddPaymentMethodField {
    clientSecret
    customer {
      createdAt
      id
      stripeCustomerId
      updatedAt
      userId
    }
    message
    success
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

  static const String influencerSubscriptionPlansField =
      'getInfluencerSubscriptionPlans';
  static const String influencerSubscriptionPlansFetch = '''
query Query(\$influencerId: String!) {
  $influencerSubscriptionPlansField(influencerId: \$influencerId) {
    active
    createdAt
    id
    influencerId
    planAmount
    planCurrency
    planFrequency
    planName
    stripePriceId
    subscriptionPlanId
    updatedAt
  }
}''';

  static const String createInfluencerSubscriptionPlanField =
      'createInfluencerSubscriptionPlan';
  static const String createInfluencerSubscriptionPlanFetch = '''
mutation CreateInfluencerSubscriptionPlan(\$input: CreateInfluencerSubscriptionPlanInput!) {
  $createInfluencerSubscriptionPlanField(input: \$input) {
    message
    plan {
      active
      createdAt
      id
      influencerId
      planAmount
      planCurrency
      planFrequency
      planName
      
      stripePriceId
      subscriptionPlanId
      updatedAt
    }
    success
  }
}''';

  static const String getDefaultPaymentMethodField = 'getDefaultPaymentMethod';
  static const String getDefaultPaymentMethodFetch = '''
query GetDefaultPaymentMethod {
  $getDefaultPaymentMethodField {
    billingAddressCity
    billingAddressCountry
    billingAddressLine1
    billingAddressLine2
    billingAddressPostalCode
    billingAddressState
    billingEmail
    billingName
    billingPhone
    cardBrand
    cardCountry
    cardLast4
    createdAt
    customerId
    displayName
    id
    isActive
    isDefault
    stripePaymentMethodId
    updatedAt
    userId
  }
}''';

    // cardExpYear
    // cardExpMonth

  static const String createSubscriptionField = 'createSubscription';
  static const String createSubscriptionFetch = '''
mutation  (\$input: CreateSubscriptionDto!) {
  $createSubscriptionField(input: \$input) {
    message
    subscription {
      autoRenew
      createdAt
      endDate
      id
      influencerSubPlanId
      isActive
      remainingDays
      startDate
      stripeSubscriptionId
      subscriberUserId
      subscriptionStatus
      updatedAt
    }
    success
  }
}''';

  static const String creditPurchaseField = 'creditPurchase';
  static const String creditPurchaseFetch = '''
mutation CreditPurchase(\$input: CreditPurchaseInput!) {
  $creditPurchaseField(input: \$input) {
    status
    transactionId
  }
}''';

  static const String getCreditLogHistoryField = 'getCreditLogHistory';
  static const String getCreditLogHistoryFetch = '''
query GetCreditLogHistory {
  getCreditLogHistory {
    logs {
      amount
      chatSessionId
      createdAt
      creditsChanged
      currency
      description
      id
      logType
      remainingCredits
      transactionId
      userId
    }
    remainingCredits
  }
}''';

  static const String setDefaultPaymentMethodField = 'setDefaultPaymentMethod';
  static const String setDefaultPaymentMethodFetch = '''
mutation SetDefaultPaymentMethod(\$paymentMethodId: Int!) {
  $setDefaultPaymentMethodField(paymentMethodId: \$paymentMethodId) {
    message
    paymentMethod {
      billingAddressCity
      billingAddressCountry
      billingAddressLine1
      billingAddressLine2
      billingAddressPostalCode
      billingAddressState
      billingEmail
      billingName
      billingPhone
      cardBrand
      cardCountry
      cardLast4
      createdAt
      customerId
      displayName
      id
      isActive
      isDefault
      stripePaymentMethodId
      updatedAt
      userId
    }
    success
  }
}''';

      // cardExpMonth
      // cardExpYear

  static const String getMySubscriptionsField = 'getMySubscriptions';
  static const String getMySubscriptionsFetch = '''
query GetMySubscriptions(\$input: GetMySubscriptionsInput) {
  $getMySubscriptionsField(input: \$input) {
    subscriptions {
      displayName
      planAmount
      profileImage
      stripeSubscriptionId
      transactions {
        amount
        brandName
        maskedCardNumber
        transactionDate
      }
      username
    }
  }
}
''';

  static const String cancelSubscriptionField = 'cancelSubscription';
  static const String cancelSubscriptionFetch = '''
mutation CancelSubscription(\$subscriptionId: String!) {
  $cancelSubscriptionField(subscriptionId: \$subscriptionId) {
    message
    subscription {
      autoRenew
      createdAt
      endDate
      id
      influencerSubPlanId
      isActive
      remainingDays
      startDate
      stripeSubscriptionId
      subscriberUserId
      subscriptionStatus
      updatedAt
    }
    success
  }
}
''';
}
