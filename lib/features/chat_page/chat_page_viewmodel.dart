import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/permissions/permission_manager.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_state.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_avatar_connex/services/graphql_chat_service.dart';
import 'package:flutter_avatar_connex/services/graphql_subscription_service.dart';
import 'package:flutter_avatar_connex/utils/secure_file_handler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';

class ChatPageViewmodel extends StateNotifier<ChatPageState> {
  ChatPageViewmodel(
    this._graphQLChatService,
    this._subscriptionService,
  ) : super(const ChatPageState()) {
    // initRecorder();
    chatFocusnode.addListener(_handleFocusChange);
  }

  final chatController = TextEditingController();
  final scrollController = ScrollController();
  final chatFocusnode = FocusNode();

  final controller1 = TextEditingController();
  final focusNode1 = FocusNode();

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _recorderReady = false;
  bool _permissionsGranted = false;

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
    AppLogger.debug(
      'Updating message flag at index $index to $isFlagged',
      'CHAT',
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
    try {
      AppLogger.debug('Initializing audio recorder', 'CHAT');

      // Request microphone permission with comprehensive handling
      final permissionResult =
          await PermissionManager.requestMicrophonePermission();

      if (permissionResult.isGranted) {
        await _recorder.openRecorder();
        _recorderReady = true;
        _permissionsGranted = true;
        AppLogger.debug('Audio recorder initialized successfully', 'CHAT');
      } else {
        _recorderReady = false;
        _permissionsGranted = false;

        if (permissionResult.isPermanentlyDenied) {
          AppLogger.warning('Microphone permission permanently denied', 'CHAT');
          state = state.copyWith(
            errorMessage: '''
Microphone permission is required for voice messages. Please enable it in Settings.''',
            hasError: true,
          );
        } else if (permissionResult.isDenied) {
          AppLogger.warning('Microphone permission denied', 'CHAT');
          state = state.copyWith(
            errorMessage:
                'Microphone permission is required for voice messages.',
            hasError: true,
          );
        } else if (permissionResult.isError) {
          AppLogger.error('Error requesting microphone permission', 'CHAT');
          state = state.copyWith(
            errorMessage:
                'Failed to request microphone permission. Please try again.',
            hasError: true,
          );
        }
      }
    } catch (e) {
      AppLogger.error('Error initializing recorder', 'CHAT', e);
      _recorderReady = false;
      _permissionsGranted = false;
      state = state.copyWith(
        errorMessage: 'Failed to initialize audio recorder.',
        hasError: true,
      );
    }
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
    try {
      // Check if recorder is ready and permissions are granted
      if (!_recorderReady || !_permissionsGranted) {
        AppLogger.warning(
          '''
Cannot start recording: recorder not ready or permissions not granted''',
          'CHAT',
        );

        // Try to reinitialize if permissions weren't granted
        if (!_permissionsGranted) {
          await initRecorder();
          if (!_permissionsGranted) {
            state = state.copyWith(
              errorMessage:
                  'Microphone permission required to record voice messages.',
              hasError: true,
            );
            return;
          }
        }

        if (!_recorderReady) {
          state = state.copyWith(
            errorMessage: 'Audio recorder is not ready. Please try again.',
            hasError: true,
          );
          return;
        }
      }

      // Double-check permission before recording
      final hasPermission =
          await PermissionManager.isPermissionGranted(Permission.microphone);
      if (!hasPermission) {
        AppLogger.warning('Microphone permission revoked', 'CHAT');
        state = state.copyWith(
          errorMessage: '''
Microphone permission was revoked. Please grant permission to record.''',
          hasError: true,
        );
        return;
      }

      final secureFile = await SecureFileHandler.createSecureTempFile(
        'voice_${DateTime.now().millisecondsSinceEpoch}.aac',
      );
      recordFilePath = secureFile.path;

      await _recorder.startRecorder(
        toFile: secureFile.path,
        codec: Codec.aacADTS,
        bitRate: 128000,
        sampleRate: 44100,
      );

      _recordingDuration = 0;
      _recordingTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        _recordingDuration++;
        state = state.copyWith(
          recordingSeconds: _recordingDuration,
          hasError: false, // Clear any previous errors
        );
      });

      state = state.copyWith(
        isRecording: true,
        hasError: false,
      );

      AppLogger.debug('Started audio recording', 'CHAT');
    } catch (e) {
      AppLogger.error('Error starting recording', 'CHAT', e);
      state = state.copyWith(
        errorMessage: 'Failed to start recording. Please try again.',
        hasError: true,
        isRecording: false,
      );
    }
  }

  Future<void> stopRecording() async {
    try {
      if (!_recorderReady) {
        AppLogger.warning('Cannot stop recording: recorder not ready', 'CHAT');
        return;
      }

      _recordingTimer?.cancel();

      final resultPath = await _recorder.stopRecorder();
      if (resultPath != null) {
        addAudioMessage(resultPath, isSender: true);
        AppLogger.debug('Audio recording saved: $resultPath', 'CHAT');
      } else {
        AppLogger.warning('Recording stopped but no file was saved', 'CHAT');
        state = state.copyWith(
          errorMessage: 'Recording failed. No audio file was created.',
          hasError: true,
        );
      }

      state = state.copyWith(
        isRecording: false,
        recordingSeconds: 0,
      );
    } catch (e) {
      AppLogger.error('Error stopping recording', 'CHAT', e);
      state = state.copyWith(
        errorMessage: 'Failed to stop recording properly.',
        hasError: true,
        isRecording: false,
      );
    }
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
    AppLogger.debug('Toggling audio message playing state', 'CHAT');
    state = state.copyWith(isAudioMessagePlaying: !state.isAudioMessagePlaying);
  }

  /// Request permissions again if they were denied
  Future<bool> retryPermissions() async {
    AppLogger.debug('Retrying permissions for chat functionality', 'CHAT');

    final result = await PermissionManager.requestMicrophonePermission();

    if (result.isGranted) {
      await initRecorder();
      state = state.copyWith(
        hasError: false,
      );
      return true;
    } else {
      if (result.isPermanentlyDenied) {
        state = state.copyWith(
          errorMessage: '''
Please enable microphone permission in Settings to use voice messages.''',
          hasError: true,
        );
      }
      return false;
    }
  }

  /// Check if voice recording is available
  bool get canRecord => _recorderReady && _permissionsGranted;

  /// Clear error state
  void clearError() {
    state = state.copyWith(
      hasError: false,
    );
  }

  void disposeRecorder() {
    _recordingTimer?.cancel();
    if (_recorderReady) {
      _recorder.closeRecorder();
    }

    // Clean up secure temporary files
    if (recordFilePath != null) {
      final file = File(recordFilePath!);
      SecureFileHandler.secureDelete(file).catchError((Object e) {
        AppLogger.error('Error cleaning up temp audio file', 'CHAT', e);
      });
    }
  }

  @override
  void dispose() {
    // Remove listeners first
    chatFocusnode.removeListener(_handleFocusChange);
    // Dispose all controllers and focus nodes
    chatController.dispose();
    controller1.dispose();
    scrollController.dispose();
    chatFocusnode.dispose();
    focusNode1.dispose();
    // Dispose audio recorder and timers
    try {
      disposeRecorder();
    } catch (e) {
      AppLogger.error('Error while disposing recorder', 'CHAT', e);
    }
    super.dispose();
  }

  final GraphQlChatService _graphQLChatService; // Dio queries/mutations
  final GraphQlSubscriptionService _subscriptionService; // Subscriptions

  Future<void> init() async {
    // await getChatroomMessagesCall();
  }

  void addMessagetoSend(
    String message,
    String chatRoomId,
  ) {
    state = state.copyWith(
      isSubmitted: true,
      message: message,
      chatroomId: chatRoomId,
    );
  }

  void setResponseTypeAndSendMessage(String responseType) {
    state = state.copyWith(
      isSubmitted: false,
      chatroomId: state.chatroomId,
      message: state.message,
      responseType: responseType,
    );
    chatController.clear();
    sendMessage();
  }

  Future<void> sendMessage() async {
    try {
      final response = await _graphQLChatService.sendMessageApiCall(
        chatroomId: state.chatroomId!,
        message: state.message!,
        responseType: state.responseType!,
      );

      AppLogger.info('ViewModel sendMessageApiCall: ${response.data}');
    } catch (e) {
      AppLogger.error('Error fetching MyChatRoomList: $e');
    } finally {}
  }

  Future<void> getChatroomMessagesCall({required String chatRoomid}) async {
    AppLogger.info('ViewModel getChatroomMessagesCall: $chatRoomid');
    try {
      final response = await _graphQLChatService.getMyChatRoomMessages(
        chatroomId: state.chatroomId!,
      );
      AppLogger.info('ViewModel getChatroomMessagesCall: $response');
    } catch (e) {
      AppLogger.error('Error fetching getChatroomMessagesCall: $e');
    } finally {}
  }

  //  void listenToMessages(String chatroomId) {
  //   _subscriptionService.subscribeMessages(chatroomId).listen((message) {
  //     if (message != null) {
  //       final updated = [...state.messages, message];
  //       state = state.copyWith(messages: updated);
  //     }
  //   });
  // }
}

final chatPageViewModelProvider =
    StateNotifierProvider<ChatPageViewmodel, ChatPageState>((ref) {
  final chatService = ref.read(graphqlChatServiceProvider);
  final subscriptionService = ref.read(graphqlSubscriptionServiceProvider);
  return ChatPageViewmodel(chatService, subscriptionService);
});
