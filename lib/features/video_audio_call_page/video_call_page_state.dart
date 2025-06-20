class VideoCallPageState {
  const VideoCallPageState({
    this.chatEnableInCall = false,
    this.videoCamOn = false,
    this.micOff = false,
    this.speakerOff = false,
    this.timerRunning = false,
    this.callDuration = Duration.zero,
    this.isLookSelectedIndex = -1,
  });

  final bool chatEnableInCall;
  final bool videoCamOn;
  final bool micOff;
  final bool speakerOff;
  final bool timerRunning;
  final Duration callDuration;
  final int isLookSelectedIndex;

  VideoCallPageState copyWith({
    bool? chatEnableInCall,
    bool? videoCamOn,
    bool? micOff,
    bool? speakerOff,
    bool? timerRunning,
    Duration? callDuration,
    int? isLookSelectedIndex,
  }) {
    return VideoCallPageState(
      chatEnableInCall: chatEnableInCall ?? this.chatEnableInCall,
      videoCamOn: videoCamOn ?? this.videoCamOn,
      micOff: micOff ?? this.micOff,
      speakerOff: speakerOff ?? this.speakerOff,
      timerRunning: timerRunning ?? this.timerRunning,
      callDuration: callDuration ?? this.callDuration,
      isLookSelectedIndex: isLookSelectedIndex ?? this.isLookSelectedIndex,
    );
  }
}
