import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_state.dart';
import 'package:flutter_avatar_connex/features/creators_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ChatPageViewmodel extends StateNotifier<ChatPageState> {
  ChatPageViewmodel() : super(const ChatPageState()) {
    initRecorder();
    chatFocusnode.addListener(_handleFocusChange);
  }

  final chatController = TextEditingController();
  final scrollController = ScrollController();
  final chatFocusnode = FocusNode();

  final controller1 = TextEditingController();
  final focusNode1 = FocusNode();

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _recorderReady = false;

  void addMessage(
    String message, {
    required String messageType,
    required bool isSender,
    required bool isFlagged,
  }) {
    chatController.clear();
    final updatedList = [
      ...state.chatMessages,
      ChatMessage(
        message: message,
        isSender: isSender,
        messageType: messageType,
        isFlagged: isFlagged,
      ),
    ];
    state = state.copyWith(chatMessages: updatedList);
  }

  void updateMessageFlag({
    required int index,
    required bool isFlagged,
  }) {
    debugPrint(
      'Updating message at index $index to flagged: $isFlagged',
    );
    if (index < 0 || index >= state.chatMessages.length) return;
    final oldMessage = state.chatMessages[index];
    final updatedMessage = oldMessage.copyWith(isFlagged: isFlagged);
    final updatedList = [...state.chatMessages];
    updatedList[index] = updatedMessage;
    state = state.copyWith(chatMessages: updatedList);
  }

  void _handleFocusChange() {
    state = state.copyWith(chatFieldFocus: chatFocusnode.hasFocus);
  }

  void updateChatFieldFocus({required bool isFocus}) {
    state = state.copyWith(chatFieldFocus: isFocus);
  }

  void isSuggestionClicked({required bool isClicked}) {
    state = state.copyWith(isSuggestionClick: isClicked);
  }

  void isLongPressedClickedStartEnd({required bool isLongPressed}) {
    state = state.copyWith(isLongPressStart: isLongPressed);
  }

  Future<void> initRecorder() async {
    // Ask for mic permission once
    final status = await Permission.microphone.request();
    if (!status.isGranted) return;

    await _recorder.openRecorder();
    _recorderReady = true;
  }

  //  Recording helpers
  Timer? _recordingTimer;
  int _recordingDuration = 0;
  String? recordFilePath;

  String get formattedRecordingTime {
    final mm = (_recordingDuration ~/ 60).toString().padLeft(1, '0');
    final ss = (_recordingDuration % 60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  Future<void> startRecording() async {
    if (!_recorderReady) return;

    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.aac';
    recordFilePath = path;

    await _recorder.startRecorder(
      toFile: path,
      codec: Codec.aacADTS,
      bitRate: 128000,
      sampleRate: 44100,
    );
    _recordingDuration = 0;
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _recordingDuration++;
      state = state.copyWith(
        recordingSeconds: _recordingDuration,
      );
    });

    state = state.copyWith(isRecording: true);
  }

  Future<void> stopRecording() async {
    if (!_recorderReady) return;
    _recordingTimer?.cancel();

    final resultPath = await _recorder.stopRecorder(); // null if not running
    if (resultPath != null) {
      addAudioMessage(resultPath, isSender: true);
    }

    state = state.copyWith(isRecording: false);
  }

  //add audio message

  void addAudioMessage(String path, {required bool isSender}) {
    final updatedList = [
      ...state.chatMessages,
      ChatMessage(
        message: '',
        audioFile: path,
        messageType: 'audio',
        isSender: isSender,
        isFlagged: false,
      ),
    ];
    state = state.copyWith(chatMessages: updatedList);
  }

  void toggleAudioMessagePlaying() {
    debugPrint(
      'Toggling audio message playing state: ${state.isAudioMessagePlaying}',
    );
    state = state.copyWith(isAudioMessagePlaying: !state.isAudioMessagePlaying);
  }
  void disposeRecorder() {}
}

final chatPageViewModelProvider =
    StateNotifierProvider<ChatPageViewmodel, ChatPageState>((ref) {
  return ChatPageViewmodel();
});
