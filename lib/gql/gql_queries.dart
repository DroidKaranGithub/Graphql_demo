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
query GetInfluencers(\$pagination: PaginationInput, \$categories: [String]) {
  $allinfluencerListFetch(pagination: \$pagination, categories: \$categories) {
    id
    userId
    firstName
    lastName
    username
    phoneNumber
    displayName
    profilePicture
    bio
    isVerified
    status
    agencyId
    createdAt
    updatedAt
    displayImage
    is_liked
    imageAssets {
      id
      userId
      imageUrl
      imageType
      alt
      createdAt
      updatedAt
    }
    categories {
      categoryId
      createdAt
      updatedAt
    }
    user {
      id
      firstName
      lastName
      fullName
      email
      phoneNumber
      userType
      status
      isEmailVerified
      isPhoneNumberVerified
      isTwoFactorEnabled
      profileImagePath
      profileImageTimestamp
      ciamUserId
      createdAt
      updatedAt
    }
    socialMediaLinks {
      id
      influencerId
      platform
      linkOrHandler
      createdAt
      updatedAt
    }
    videoAssets {
      id
      userId
      videoUrl
      videoType
      createdAt
      updatedAt
    }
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

  static const String stepOneUploadPhotoIdsField = 'stepOneUploadPhotoIds';
  static const String stepOneUploadPhotoIdsFetch = '''
mutation StepOneUploadPhotoIds(\$influencerId: String, \$govtId: Upload, \$selfieWithGovtId: Upload) {
  $stepOneUploadPhotoIdsField(influencerId: \$influencerId, govtId: \$govtId, selfieWithGovtId: \$selfieWithGovtId) {
    success
    message
  }
  }''';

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
    cardExpMonth
    cardExpYear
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

  static const String stepThreeUploadPersonalityQuestionnaireField =
      'stepThreeUploadPersonalityQuestionnaire';
  static const String stepThreeUploadPersonalityQuestionnaireFetch = '''
mutation StepThreeUploadPersonalityQuestionnaire(\$input: StepThreeInput!) {
  $stepThreeUploadPersonalityQuestionnaireField(input:\$input) {
    success
    message
    statusCode
  }
}''';

  static const String stepTwoUpdateInfluencerProfileField =
      'stepTwoUpdateInfluencerProfile';
  static const String stepTwoUpdateInfluencerProfileFetch = '''
mutation StepTwoUpdateInfluencerProfile(\$displayImage: Upload, \$input: UpdateInfluencerInput!,) {
  $stepTwoUpdateInfluencerProfileField(displayImage: \$displayImage, input: \$input) {
    message
    success
   
  }
}''';

  static const String stepTwoUploadAvatarVideosField =
      'stepTwoUploadAvatarVideos';
  static const String stepTwoUploadAvatarVideosFetch = '''
mutation StepTwoUploadAvatarVideos(\$files: [Upload]) {
  $stepTwoUploadAvatarVideosField(files: \$files) {
    fileUrl
    message
    success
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

  static const String stepFourUploadIntroductoryInterviewField =
      'stepFourUploadIntroductoryInterview';
  static const String stepFourUploadIntroductoryInterviewFetch = '''
mutation Mutation(\$input: StepFourInput!) {
  $stepFourUploadIntroductoryInterviewField(input: \$input) {
    message
    message
    statusCode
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
    cardExpMonth
    cardExpYear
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

  static const String createSubscriptionField = 'createSubscription';
  static const String createSubscriptionFetch = '''
mutation CreateSubscription(\$input: CreateSubscriptionDto!) {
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

  static const String getOnboardingProgressField = 'getOnboardingProgress';
  static const String getOnboardingProgressFetch = '''
query GetOnboardingProgress(\$userId: ID!) {
  $getOnboardingProgressField(userId: \$userId) {
    success
    message
    progress {
      influencerId
      currentStep
      status
      completedSteps
      totalSteps
      completionPercentage
      lastCompletedAt
      questionnaireAnswers {
        id
        influencerId
        questionId
        answer
        createdAt
        updatedAt
      }
      interviewSessions {
        id
        influencerId
        interviewChatId
        createdAt
        updatedAt
      }
    }
  }
}''';

  static const String loginUserDetailField = 'me';
  static const String loginUserDetailFetch = '''
query Me {
  $loginUserDetailField {
    id
    firstName
    lastName
    fullName
    email
    phoneNumber
    userType
    status
    isEmailVerified
    isPhoneNumberVerified
    isTwoFactorEnabled
    profileImagePath
    profileImageTimestamp
    ciamUserId
    interests {
      id
      name
      displayName
      description
      cms_category_id
      base64Icon
      icon
      active
    }
    chatExperience
    createdAt
    updatedAt
    fan {
      id
      userId
      name
      username
      status
      createdAt
      updatedAt
    }
    influencer {
      id
      userId
      firstName
      lastName
      username
      phoneNumber
      displayName
      profilePicture
      bio
      isVerified
      status
      agencyId
      createdAt
      updatedAt
      displayImage
      is_liked
      socialMediaLinks {
        id
        influencerId
        platform
        linkOrHandler
        createdAt
        updatedAt
      }
      imageAssets {
        id
        userId
        imageUrl
        imageType
        alt
        createdAt
        updatedAt
      }
      videoAssets {
        id
        userId
        videoUrl
        videoType
        createdAt
        updatedAt
      }
    }
    agency {
      id
      userId
      name
      description
      logo
      status
      contactInfo
      createdAt
      updatedAt
    }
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
      cardExpMonth
      cardExpYear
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

  static const String createConsentField = 'createConsent';
  static const String createConsentFetch = r'''
mutation Mutation($input: CreateConsentInput!) {
  createConsent(input: $input) {
    consentId
    consentText
    message
  }
}''';
  static const String popularInfluencersField = 'popularInfluencers';
  static const String popularInfluencersFetch = '''
query Query(\$page: Int, \$limit: Int, \$categories: [String]) {
  $popularInfluencersField(page: \$page, limit: \$limit, categories: \$categories) {
    success
    message
    influencers {
      id
      userId
      firstName
      lastName
      username
      phoneNumber
      displayName
      bio
      isVerified
      status
      createdAt
      updatedAt
      is_liked
      socialMediaLinks {
        id
        influencerId
        platform
        linkOrHandler
        createdAt
        updatedAt
      }
      imageAssets {
        id
        userId
        imageUrl
        imageType
        alt
        originalFilename
        contentType
        uploadedAt
        updatedAt
      }
      videoAssets {
        id
        userId
        videoUrl
        videoType
        createdAt
        updatedAt
      }
      user {
        id
        firstName
        lastName
        fullName
        email
        phoneNumber
        userType
        status
        isEmailVerified
        isPhoneNumberVerified
        isTwoFactorEnabled
        profileImagePath
        profileImageTimestamp
        ciamUserId
        interests {
          id
          name
          displayName
          description
          cms_category_id
          base64Icon
          icon
          active
        }
        chatExperience
        createdAt
        updatedAt
        imageAssets {
          id
          userId
          imageUrl
          imageType
          alt
          originalFilename
          contentType
          uploadedAt
          updatedAt
        }
      }
    }
    pagination {
      page
      limit
      totalItems
      totalPages
      hasNextPage
      hasPreviousPage
    }
  }
}''';
}
