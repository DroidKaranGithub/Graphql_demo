import 'dart:async';

import 'package:flutter_avatar_connex/features/video_audio_call_page/video_call_page_state.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

class VideoAudiCallViewModel extends StateNotifier<VideoCallPageState> {
  VideoAudiCallViewModel() : super(const VideoCallPageState());

  late VideoPlayerController controller;
  Timer? _callTimer;

  void chatIconClick() {
    state = state.copyWith(
      chatEnableInCall: !state.chatEnableInCall,
    );
  }

  void videoCamIconClick() {
    state = state.copyWith(
      videoCamOn: !state.videoCamOn,
    );
    if (state.videoCamOn) {
      controller.play();
    } else {
      controller.pause();
    }
  }

  void micIconClick() {
    state = state.copyWith(
      micOff: !state.micOff,
    );
  }

  void speakerIconClick() {
    state = state.copyWith(
      speakerOff: !state.speakerOff,
    );
  }

  Future<void> initVideoPlayer() async {
    controller = VideoPlayerController.asset(ImageConst.videoCallDemo);
    await controller.initialize();
    await controller.setLooping(true);
  }

  Future<void> startVideo() async {
    if (state.videoCamOn) {
      await controller.play();
      startTimer();
    }
  }

  void startTimer() {
    if (_callTimer != null) return;
    state = state.copyWith(timerRunning: true);
    _callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      state = state.copyWith(
        callDuration: state.callDuration + const Duration(seconds: 1),
      );
    });
  }

  void stopTimer() {
    _callTimer?.cancel();
    _callTimer = null;
    state = state.copyWith(timerRunning: false);
  }

  void resetTimer() {
    stopTimer();
    state = state.copyWith(callDuration: Duration.zero);
    state = state.copyWith(timerRunning: false);
    state = state.copyWith(videoCamOn: false);
  }

  void toggleTimer() {
    state.timerRunning ? stopTimer() : startTimer();
  }

  void selectedLookIndex(int index) {
    state = state.copyWith(isLookSelectedIndex: index);
  }
}

final videoAudiCallViewModelProvider =
    StateNotifierProvider<VideoAudiCallViewModel, VideoCallPageState>((ref) {
  return VideoAudiCallViewModel();
});
