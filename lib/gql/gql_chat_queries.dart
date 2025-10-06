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


}
