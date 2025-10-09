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

  static const String allinfluencerListField = 'getInfluencers';
  static const String allInfluencersListFetch = '''
query GetInfluencers(\$pagination: PaginationInput) {
  $allinfluencerListField(pagination: \$pagination) {
    id
    userId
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
      fan {
        id
        userId
        name
        username
        status
        profileImage
        imageAssets {
          id
          userId
          imageUrl
          imageType
          alt
          originalFilename
          contentType
          variants {
            assetId
            label
            format
            width
            height
            quality
            size
            blobPath
          }
          uploadedAt
          updatedAt
        }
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
          createdAt
          updatedAt
          variants {
            assetId
            label
            format
            width
            height
            quality
            size
            blobPath
          }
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
      imageAssets {
        id
        userId
        imageUrl
        imageType
        alt
        originalFilename
        contentType
        variants {
          assetId
          label
          format
          width
          height
          quality
          size
          blobPath
        }
        uploadedAt
        createdAt
        updatedAt
      }
    }
    firstName
    lastName
    username
    phoneNumber
    displayName
    bio
    isVerified
    status
    agencyId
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
      variants {
        assetId
        label
        format
        width
        height
        quality
        size
        blobPath
      }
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
  }
}''';

  static const String influencerListWithCategoryField = 'getInfluencers';
  static const String influencersListWithCategoryFetch = '''
query GetInfluencers(\$pagination: PaginationInput, \$categories: [String]) {
  $influencerListWithCategoryField(pagination: \$pagination, categories: \$categories) {
    id
    userId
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
      fan {
        id
        userId
        name
        username
        status
        profileImage
        imageAssets {
          id
          userId
          imageUrl
          imageType
          alt
          originalFilename
          contentType
          variants {
            assetId
            label
            format
            width
            height
            quality
            size
            blobPath
          }
          uploadedAt
          updatedAt
        }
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
          createdAt
          updatedAt
          variants {
            assetId
            label
            format
            width
            height
            quality
            size
            blobPath
          }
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
      imageAssets {
        id
        userId
        imageUrl
        imageType
        alt
        originalFilename
        contentType
        variants {
          assetId
          label
          format
          width
          height
          quality
          size
          blobPath
        }
        uploadedAt
        createdAt
        updatedAt
      }
    }
    firstName
    lastName
    username
    phoneNumber
    displayName
    bio
    isVerified
    status
    agencyId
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
      variants {
        assetId
        label
        format
        width
        height
        quality
        size
        blobPath
      }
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
  }
}''';

  static const String stepOneUploadConsentVideoField =
      'stepOneUploadConsentVideo';
  static const String stepOneUploadConsentVideoFetch = '''
  mutation StepOneUploadConsentVideo(\$file: Upload) {
  $stepOneUploadConsentVideoField(file: \$file) {
    fileUrl
    message
    success
  }
}''';

  static const String stepOneUploadPhotoIdsField = 'stepOneUploadPhotoIds';
  static const String stepOneUploadPhotoIdsFetch = '''
mutation StepOneUploadPhotoIds(\$govtId: Upload, \$selfieWithGovtId: Upload) {
  $stepOneUploadPhotoIdsField(govtId: \$govtId, selfieWithGovtId: \$selfieWithGovtId) {
    message
    success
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
    influencerId
    fanId
    chatExperience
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
      profileImage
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
  }
}''';

  static const String fanUnFavouriteInfluencerField =
      'fanUnFavouriteInfluencer';
  static const String fanUnFavouriteInfluencerFetch = '''
mutation FanUnFavouriteInfluencer(\$influencerId: ID!) {
  $fanUnFavouriteInfluencerField(influencerId: \$influencerId)
}''';

  static const String fanFavouriteInfluencerField = 'fanFavouriteInfluencer';
  static const String fanFavouriteInfluencerFetch = '''
mutation FanFavouriteInfluencer(\$influencerId: ID!) {
  $fanFavouriteInfluencerField(influencerId: \$influencerId)
}''';

  static const String registerUserDeviceField = 'registerUserDevice';
  static const String registerUserDeviceFetch = '''
mutation RegisterUserDevice(\$deviceId: String!, \$deviceType: DeviceType!) {
  $registerUserDeviceField(deviceId: \$deviceId, deviceType: \$deviceType) {
    success
    message
    device {
      id
      ciamUserId
      deviceId
      deviceType
      status
      createdAt
      updatedAt
    }
  }
}''';

  static const String getDashboardField = 'getDashboard';
  static const String getDashboardFetch = '''
query GetDashboard {
 $getDashboardField {
    influencerCategoryWise {
      popular {
        id
        userId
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
          fan {
            id
            userId
            name
            username
            status
            profileImage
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
            agencyId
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
        }
        firstName
        lastName
        username
        phoneNumber
        displayName
        bio
        isVerified
        status
        agencyId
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
      }
    }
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

  static const String fanFavouriteInfluencersListField =
      'fanFavouriteInfluencers';
  static const String fanFavouriteInfluencersListFetch = '''
query FanFavouriteInfluencers(\$pagination: PaginationInput) {
  $fanFavouriteInfluencersListField(pagination: \$pagination) {
    success
    message
    influencers {
      id
      firstName
      lastName
      username
      bio
      displayImage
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

  static const String updateUserTypeField = 'updateUserType';
  static const String updateUserTypeFetch = '''
mutation UpdateUserType(\$userType: UserType!) {
  $updateUserTypeField(userType: \$userType) {
    success
    message
  }
}''';

  static const String stepFiveAddSocialMediaLinksField =
      'stepFiveAddSocialMediaLinks';
  static const String stepFiveAddSocialMediaLinksFetch = '''
mutation Mutation(\$input: AddSocialMediaLinksInput!) {
  $stepFiveAddSocialMediaLinksField(input: \$input) {
    success
    message
    socialMediaLinks {
      id
      influencerId
      platform
      linkOrHandler
      createdAt
      updatedAt
    }
  }
}''';

  static const String updateUserInterestsField = 'updateUserInterests';
  static const String updateUserInterestsFetch = '''
mutation UpdateUserInterests(\$input: UpdateUserInterestsInput!) {
  $updateUserInterestsField(input: \$input) {
    success
    message
    user {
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
      fullName
      firstName
      id
    }
  }
}''';

  static const String updateChatExperienceField = 'updateChatExperience';
  static const String updateChatExperienceFetch = '''
mutation UpdateChatExperience(\$input: UpdateChatExperienceInput!) {
  $updateChatExperienceField(input: \$input) {
    success
    message
    chatExperience
  }
}''';

  static const String updateProfileImageField = 'updateProfileImage';
  static const String updateProfileImageFetch = '''
mutation UpdateProfileImage(\$profileImage: Upload!) {
  $updateProfileImageField(profileImage: \$profileImage) {
    success
    message
    imageUrl
    user {
      profileImagePath
      profileImageTimestamp
    }
  }
}''';

  static const String getInfluencerByUserIdField = 'getInfluencerByUserId';
  static const String getInfluencerByUserIdFetch = '''
query GetInfluencerByUserId(\$userId: ID!) {
  $getInfluencerByUserIdField(userId: \$userId) {
    id
    userId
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
      chatExperience
      createdAt
      updatedAt
      influencer {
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
      fanId
      influencerId
    }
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
  }
}''';

  static const String updateInfluencerProfileField = 'updateInfluencerProfile';
  static const String updateInfluencerProfileFetch = '''
mutation UpdateInfluencerProfile(\$input: UpdateInfluencerProfileInput!) {
  $updateInfluencerProfileField(input: \$input) {
    success
    message
    influencer {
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
    }
  }
}''';
}



// arts {
//         id
//         userId
//         user {
//           id
//           firstName
//           lastName
//           fullName
//           email
//           phoneNumber
//           userType
//           status
//           isEmailVerified
//           isPhoneNumberVerified
//           isTwoFactorEnabled
//           profileImagePath
//           profileImageTimestamp
//           ciamUserId
//           interests {
//             id
//             name
//             displayName
//             description
//             cms_category_id
//             base64Icon
//             icon
//             active
//           }
//           chatExperience
//           createdAt
//           updatedAt
//           fan {
//             id
//             userId
//             name
//             username
//             status
//             profileImage
//             createdAt
//             updatedAt
//           }
//           influencer {
//             id
//             userId
//             firstName
//             lastName
//             username
//             phoneNumber
//             displayName
//             bio
//             isVerified
//             status
//             createdAt
//             updatedAt
//             is_liked
//             socialMediaLinks {
//               id
//               influencerId
//               platform
//               linkOrHandler
//               createdAt
//               updatedAt
//             }
//             imageAssets {
//               id
//               userId
//               imageUrl
//               imageType
//               alt
//               originalFilename
//               contentType
//               uploadedAt
//               updatedAt
//             }
//             videoAssets {
//               id
//               userId
//               videoUrl
//               videoType
//               createdAt
//               updatedAt
//             }
//             agencyId
//           }
//           imageAssets {
//             id
//             userId
//             imageUrl
//             imageType
//             alt
//             originalFilename
//             contentType
//             uploadedAt
//             updatedAt
//           }
//         }
//         firstName
//         lastName
//         username
//         phoneNumber
//         displayName
//         bio
//         isVerified
//         status
//         agencyId
//         createdAt
//         updatedAt
//         is_liked
//         socialMediaLinks {
//           id
//           influencerId
//           platform
//           linkOrHandler
//           createdAt
//           updatedAt
//         }
//         imageAssets {
//           id
//           userId
//           imageUrl
//           imageType
//           alt
//           originalFilename
//           contentType
//           uploadedAt
//           updatedAt
//         }
//         videoAssets {
//           id
//           userId
//           videoUrl
//           videoType
//           createdAt
//           updatedAt
//         }
//       }
// author {
//         id
//         userId
//         user {
//           id
//           firstName
//           lastName
//           fullName
//           email
//           phoneNumber
//           userType
//           status
//           isEmailVerified
//           isPhoneNumberVerified
//           isTwoFactorEnabled
//           profileImagePath
//           profileImageTimestamp
//           ciamUserId
//           interests {
//             id
//             name
//             displayName
//             description
//             cms_category_id
//             base64Icon
//             icon
//             active
//           }
//           chatExperience
//           createdAt
//           updatedAt
//           fan {
//             id
//             userId
//             name
//             username
//             status
//             profileImage
//             createdAt
//             updatedAt
//           }
//           influencer {
//             id
//             userId
//             firstName
//             lastName
//             username
//             phoneNumber
//             displayName
//             bio
//             isVerified
//             status
//             createdAt
//             updatedAt
//             is_liked
//             socialMediaLinks {
//               id
//               influencerId
//               platform
//               linkOrHandler
//               createdAt
//               updatedAt
//             }
//             imageAssets {
//               id
//               userId
//               imageUrl
//               imageType
//               alt
//               originalFilename
//               contentType
//               uploadedAt
//               updatedAt
//             }
//             videoAssets {
//               id
//               userId
//               videoUrl
//               videoType
//               createdAt
//               updatedAt
//             }
//             agencyId
//           }
//           imageAssets {
//             id
//             userId
//             imageUrl
//             imageType
//             alt
//             originalFilename
//             contentType
//             uploadedAt
//             updatedAt
//           }
//         }
//         firstName
//         lastName
//         username
//         phoneNumber
//         displayName
//         bio
//         isVerified
//         status
//         agencyId
//         createdAt
//         updatedAt
//         is_liked
//         socialMediaLinks {
//           id
//           influencerId
//           platform
//           linkOrHandler
//           createdAt
//           updatedAt
//         }
//         imageAssets {
//           id
//           userId
//           imageUrl
//           imageType
//           alt
//           originalFilename
//           contentType
//           uploadedAt
//           updatedAt
//         }
//         videoAssets {
//           id
//           userId
//           videoUrl
//           videoType
//           createdAt
//           updatedAt
//         }
//       }
//       cooking {
//         id
//         userId
//         user {
//           id
//           firstName
//           lastName
//           fullName
//           email
//           phoneNumber
//           userType
//           status
//           isEmailVerified
//           isPhoneNumberVerified
//           isTwoFactorEnabled
//           profileImagePath
//           profileImageTimestamp
//           ciamUserId
//           interests {
//             id
//             name
//             displayName
//             description
//             cms_category_id
//             base64Icon
//             icon
//             active
//           }
//           chatExperience
//           createdAt
//           updatedAt
//           fan {
//             id
//             userId
//             name
//             username
//             status
//             profileImage
//             createdAt
//             updatedAt
//           }
//           influencer {
//             id
//             userId
//             firstName
//             lastName
//             username
//             phoneNumber
//             displayName
//             bio
//             isVerified
//             status
//             createdAt
//             updatedAt
//             is_liked
//             socialMediaLinks {
//               id
//               influencerId
//               platform
//               linkOrHandler
//               createdAt
//               updatedAt
//             }
//             imageAssets {
//               id
//               userId
//               imageUrl
//               imageType
//               alt
//               originalFilename
//               contentType
//               uploadedAt
//               updatedAt
//             }
//             videoAssets {
//               id
//               userId
//               videoUrl
//               videoType
//               createdAt
//               updatedAt
//             }
//             agencyId
//           }
//           imageAssets {
//             id
//             userId
//             imageUrl
//             imageType
//             alt
//             originalFilename
//             contentType
//             uploadedAt
//             updatedAt
//           }
//         }
//         firstName
//         lastName
//         username
//         phoneNumber
//         displayName
//         bio
//         isVerified
//         status
//         agencyId
//         createdAt
//         updatedAt
//         is_liked
//         socialMediaLinks {
//           id
//           influencerId
//           platform
//           linkOrHandler
//           createdAt
//           updatedAt
//         }
//         imageAssets {
//           id
//           userId
//           imageUrl
//           imageType
//           alt
//           originalFilename
//           contentType
//           uploadedAt
//           updatedAt
//         }
//         videoAssets {
//           id
//           userId
//           videoUrl
//           videoType
//           createdAt
//           updatedAt
//         }
//       }
//       fitness {
//         id
//         userId
//         user {
//           id
//           firstName
//           lastName
//           fullName
//           email
//           phoneNumber
//           userType
//           status
//           isEmailVerified
//           isPhoneNumberVerified
//           isTwoFactorEnabled
//           profileImagePath
//           profileImageTimestamp
//           ciamUserId
//           interests {
//             id
//             name
//             displayName
//             description
//             cms_category_id
//             base64Icon
//             icon
//             active
//           }
//           chatExperience
//           createdAt
//           updatedAt
//           fan {
//             id
//             userId
//             name
//             username
//             status
//             profileImage
//             createdAt
//             updatedAt
//           }
//           influencer {
//             id
//             userId
//             firstName
//             lastName
//             username
//             phoneNumber
//             displayName
//             bio
//             isVerified
//             status
//             createdAt
//             updatedAt
//             is_liked
//             socialMediaLinks {
//               id
//               influencerId
//               platform
//               linkOrHandler
//               createdAt
//               updatedAt
//             }
//             imageAssets {
//               id
//               userId
//               imageUrl
//               imageType
//               alt
//               originalFilename
//               contentType
//               uploadedAt
//               updatedAt
//             }
//             videoAssets {
//               id
//               userId
//               videoUrl
//               videoType
//               createdAt
//               updatedAt
//             }
//             agencyId
//           }
//           imageAssets {
//             id
//             userId
//             imageUrl
//             imageType
//             alt
//             originalFilename
//             contentType
//             uploadedAt
//             updatedAt
//           }
//         }
//         firstName
//         lastName
//         username
//         phoneNumber
//         displayName
//         bio
//         isVerified
//         status
//         agencyId
//         createdAt
//         updatedAt
//         is_liked
//         socialMediaLinks {
//           id
//           influencerId
//           platform
//           linkOrHandler
//           createdAt
//           updatedAt
//         }
//         imageAssets {
//           id
//           userId
//           imageUrl
//           imageType
//           alt
//           originalFilename
//           contentType
//           uploadedAt
//           updatedAt
//         }
//         videoAssets {
//           id
//           userId
//           videoUrl
//           videoType
//           createdAt
//           updatedAt
//         }
//       }
//       music {
//         id
//         userId
//         user {
//           id
//           firstName
//           lastName
//           fullName
//           email
//           phoneNumber
//           userType
//           status
//           isEmailVerified
//           isPhoneNumberVerified
//           isTwoFactorEnabled
//           profileImagePath
//           profileImageTimestamp
//           ciamUserId
//           interests {
//             id
//             name
//             displayName
//             description
//             cms_category_id
//             base64Icon
//             icon
//             active
//           }
//           chatExperience
//           createdAt
//           updatedAt
//           fan {
//             id
//             userId
//             name
//             username
//             status
//             profileImage
//             createdAt
//             updatedAt
//           }
//           influencer {
//             id
//             userId
//             firstName
//             lastName
//             username
//             phoneNumber
//             displayName
//             bio
//             isVerified
//             status
//             createdAt
//             updatedAt
//             is_liked
//             socialMediaLinks {
//               id
//               influencerId
//               platform
//               linkOrHandler
//               createdAt
//               updatedAt
//             }
//             imageAssets {
//               id
//               userId
//               imageUrl
//               imageType
//               alt
//               originalFilename
//               contentType
//               uploadedAt
//               updatedAt
//             }
//             videoAssets {
//               id
//               userId
//               videoUrl
//               videoType
//               createdAt
//               updatedAt
//             }
//             agencyId
//           }
//           imageAssets {
//             id
//             userId
//             imageUrl
//             imageType
//             alt
//             originalFilename
//             contentType
//             uploadedAt
//             updatedAt
//           }
//         }
//         firstName
//         lastName
//         username
//         phoneNumber
//         displayName
//         bio
//         isVerified
//         status
//         agencyId
//         createdAt
//         updatedAt
//         is_liked
//         socialMediaLinks {
//           id
//           influencerId
//           platform
//           linkOrHandler
//           createdAt
//           updatedAt
//         }
//         imageAssets {
//           id
//           userId
//           imageUrl
//           imageType
//           alt
//           originalFilename
//           contentType
//           uploadedAt
//           updatedAt
//         }
//         videoAssets {
//           id
//           userId
//           videoUrl
//           videoType
//           createdAt
//           updatedAt
//         }
//       }
// sports {
//         id
//         userId
//         user {
//           id
//           firstName
//           lastName
//           fullName
//           email
//           phoneNumber
//           userType
//           status
//           isEmailVerified
//           isPhoneNumberVerified
//           isTwoFactorEnabled
//           profileImagePath
//           profileImageTimestamp
//           ciamUserId
//           interests {
//             id
//             name
//             displayName
//             description
//             cms_category_id
//             base64Icon
//             icon
//             active
//           }
//           chatExperience
//           createdAt
//           updatedAt
//           fan {
//             id
//             userId
//             name
//             username
//             status
//             profileImage
//             createdAt
//             updatedAt
//           }
//           influencer {
//             id
//             userId
//             firstName
//             lastName
//             username
//             phoneNumber
//             displayName
//             bio
//             isVerified
//             status
//             createdAt
//             updatedAt
//             is_liked
//             socialMediaLinks {
//               id
//               influencerId
//               platform
//               linkOrHandler
//               createdAt
//               updatedAt
//             }
//             imageAssets {
//               id
//               userId
//               imageUrl
//               imageType
//               alt
//               originalFilename
//               contentType
//               uploadedAt
//               updatedAt
//             }
//             videoAssets {
//               id
//               userId
//               videoUrl
//               videoType
//               createdAt
//               updatedAt
//             }
//             agencyId
//           }
//           imageAssets {
//             id
//             userId
//             imageUrl
//             imageType
//             alt
//             originalFilename
//             contentType
//             uploadedAt
//             updatedAt
//           }
//         }
//         firstName
//         lastName
//         username
//         phoneNumber
//         displayName
//         bio
//         isVerified
//         status
//         agencyId
//         createdAt
//         updatedAt
//         is_liked
//         socialMediaLinks {
//           id
//           influencerId
//           platform
//           linkOrHandler
//           createdAt
//           updatedAt
//         }
//         imageAssets {
//           id
//           userId
//           imageUrl
//           imageType
//           alt
//           originalFilename
//           contentType
//           uploadedAt
//           updatedAt
//         }
//         videoAssets {
//           id
//           userId
//           videoUrl
//           videoType
//           createdAt
//           updatedAt
//         }
//       }
