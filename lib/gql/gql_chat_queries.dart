class GraphQlChatQueries {
  static const String getMyChatroomsField = 'getMyChatrooms';
  static const String getMyChatroomsFetch = '''
query GetMyChatrooms(\$roles: [ChatroomMemberRole!]!) {
  $getMyChatroomsField(roles: \$roles) {
    displayPictureBlobPath
    displayPictureUrl
    id
    organizerId
    subtitle
    title
  }
}''';

  static const String getChatroomIdWithMembersField =
      'getChatroomIdWithMembers';
  static const String getChatroomIdWithMembersFetch = '''
query Query(\$members: [ChatroomMemberInput!]!) {
  $getChatroomIdWithMembersField(members: \$members)
}''';

  static const String createChatroomField = 'createChatroom';
  static const String createChatroomFetch = '''
mutation CreateChatroom(\$createChatroomRequest: CreateChatroomRequest!) {
  $createChatroomField(createChatroomRequest: \$createChatroomRequest) {
    error {
      code
      httpStatus
      message
    }
    id
    status
  }
}''';

  static const String subscribeMessagesField = 'onChatroomMessage';
  static const String subscribeMessagesFetch = '''
subscription Subscription(\$chatroomId: String!) {
  $subscribeMessagesField(chatroomId: \$chatroomId) {
    audio {
      expiresAt
      mimeType
      url
    }
    chatroomId
    contentType
    createdAt
    kind
    messageId
    relatedMessageId
    text
    video {
      expiresAt
      subtitlesUrl
      thumbnailUrl
      url
    }
  }
}''';

  static const String getChatroomMessagesField = 'getChatroomMessages';
  static const String getChatroomMessagesFetch = '''
query GetChatroomMessages(\$chatroomId: String!,
 \$limit: Int!, 
 \$contentTypes: [ContentType!],
  \$includeDeleted: Boolean!, 
  \$before: String) {
  $getChatroomMessagesField(chatroomId: \$chatroomId,
   limit: \$limit, 
   contentTypes: \$contentTypes,
    includeDeleted: \$includeDeleted,
     before: \$before) {
    audio {
      expiresAt
      mimeType
      url
    }
    chatroomId
    contentType
    createdAt
    kind
    messageId
    relatedMessageId
    text
    video {
      expiresAt
      subtitlesUrl
      thumbnailUrl
      url
    }
  }
}''';

  static const String sendMessageField = 'sendMessage';
  static const String sendMessageFetch = '''
mutation SendMessage(\$request: SendChatMessageRequestDto!) {
  $sendMessageField(request: \$request) {
    error {
      code
      httpStatus
      message
    }
    status
  }
}''';
}
