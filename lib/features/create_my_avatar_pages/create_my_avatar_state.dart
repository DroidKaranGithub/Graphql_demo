class CreateMyAvatarState {
  const CreateMyAvatarState({
    this.isVideoInitialized = false,
    this.isPlaying = false,
    this.isFileSelectClick = false,
    this.createAvatarStep = 0,
  });

  final bool isVideoInitialized;
  final bool isPlaying;
  final bool isFileSelectClick;
  final int createAvatarStep;

  CreateMyAvatarState copyWith({
    bool? isVideoInitialized,
    bool? isPlaying,
    bool? isFileSelectClick,
    int? createAvatarStep,
  }) {
    return CreateMyAvatarState(
      isVideoInitialized: isVideoInitialized ?? this.isVideoInitialized,
      isPlaying: isPlaying ?? this.isPlaying,
      isFileSelectClick: isFileSelectClick ?? this.isFileSelectClick,
      createAvatarStep: createAvatarStep ?? this.createAvatarStep,
    );
  }
}
