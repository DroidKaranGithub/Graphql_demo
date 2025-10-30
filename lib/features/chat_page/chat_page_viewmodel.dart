import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/permissions/permission_manager.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_state.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql/queries/get_chatroom_messages_list.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql/queries/on_chatroom_message.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/services/graphql_chat_service.dart';
import 'package:flutter_avatar_connex/utils/secure_file_handler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';

class ChatPageViewmodel extends StateNotifier<ChatPageState> {
  ChatPageViewmodel(
    this._graphQLChatService,
  ) : super(const ChatPageState()) {
    // initRecorder();
    chatFocusnode.addListener(_handleFocusChange);
  }
  StreamSubscription<Subscription$OnChatroomMessage$onChatroomMessage?>?
      _chatSubscription;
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
    // final updatedList = [
    //   ...state.chatMessages,
    //   ChatMessage(
    //     message: message,
    //     isSender: isSender,
    //     messageType: messageType,
    //     isFlagged: isFlagged,
    //   ),
    // ];
    // state = state.copyWith(chatMessages: updatedList);
    // sendMessage(context);
  }

  // void updateMessageFlag({
  //   required int index,
  //   required bool isFlagged,
  // }) {
  //   AppLogger.debug(
  //     'Updating message flag at index $index to $isFlagged',
  //     'CHAT',
  //   );
  //   if (index < 0 || index >= state.chatMessages.length) return;
  //   final oldMessage = state.chatMessages[index];
  //   final updatedMessage = oldMessage.copyWith(isFlagged: isFlagged);
  //   final updatedList = [...state.chatMessages];
  //   updatedList[index] = updatedMessage;
  //   state = state.copyWith(chatMessages: updatedList);
  // }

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
    // final updatedList = [
    //   ...state.chatMessages,
    //   ChatMessage(
    //     message: '',
    //     audioFile: path,
    //     messageType: 'audio',
    //     isSender: isSender,
    //     isFlagged: false,
    //   ),
    // ];
    // state = state.copyWith(chatMessages: updatedList);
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
    _chatSubscription?.cancel();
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

  void setResponseTypeAndSendMessage(
    BuildContext context,
    Enum$ResponseType responseType,
  ) {
    state = state.copyWith(
      isSubmitted: false,
      chatroomId: state.chatroomId,
      message: state.message,
      responseType: responseType,
    );
    chatController.clear();
    sendMessage(context);
  }

  Future<void> sendMessage(BuildContext context) async {
    try {
      final response = await _graphQLChatService.sendMessageApiCall(
        chatroomId: state.chatroomId!,
        message: state.message!,
        responseType: state.responseType!,
      );
      AppLogger.info('ViewModel sendMessageApiCall: $response');
      if (response?.sendMessage.error != null) {
        AppLogger.error(
          'Error sending message: ${response?.sendMessage.error}',
        );
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 3),
              content: Text(
                response?.sendMessage.error?.message ??
                    'Something went wrong while sending the message',
              ),
            ),
          );
        }
      } else {
        final now = DateTime.now().toUtc();
        final isoDate = now.toIso8601String();
        final newMessages = Query$GetChatroomMessages$getChatroomMessages(
          text: state.message,
          createdAt: isoDate,
          chatroomId: state.chatroomId!,
          contentType: Enum$ContentType.TEXT,
          kind: Enum$ChatroomMessageKind.USER,
          messageId: '0',
        );
        AppLogger.info(
          'New chat message received: ${newMessages.text}',
        );
        state = state.copyWith(
          messagesList: List.from(state.messagesList ?? [])..add(newMessages),
        );

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (scrollController.hasClients) {
            scrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
      }
    } catch (e) {
      AppLogger.error('Error fetching MyChatRoomList: $e');
    } finally {}
  }

  Future<void> getChatroomMessagesCall({required String chatRoomid}) async {
    AppLogger.info('ViewModel getChatroomMessagesCall: $chatRoomid');
    state = state.copyWith(isLoading: true);
    try {
      final response = await _graphQLChatService.getMyChatRoomMessages(
        chatroomId: chatRoomid,
      );
      state = state.copyWith(
        getChatroomMessagesResponse: response,
        messagesList: response?.getChatroomMessages,
        isLoading: false,
      );
      AppLogger.info('ViewModel getChatroomMessagesCall: $response');
    } catch (e) {
      AppLogger.error('Error fetching getChatroomMessagesCall: $e');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  //  void listenToMessages(String chatroomId) {
  //   _subscriptionService.subscribeMessages(chatroomId).listen((message) {
  //     if (message != null) {
  //       final updated = [...state.messages, message];
  //       state = state.copyWith(messages: updated);
  //     }
  //   });
  // }

  void subscribeToChatMessages({required String chatRoomId}) {
    AppLogger.info('ViewModel subscribeToChatMessages: $chatRoomId');

    // Cancel any old subscription before starting a new one
    _chatSubscription?.cancel();

    _chatSubscription = _graphQLChatService
        .subscribeToChatMessages(chatroomId: chatRoomId)
        .listen(
      (response) {
        AppLogger.info('subscribeToChatMessages: response $response');
        if (response == null) return;

        AppLogger.info(
          'New chat message received: ${response.text}',
        );
        AppLogger.info(
          'New message received: ${state.messagesList?.length} total messages',
        );

        // Update your state when new message(s) arrive
        final newMessages = Query$GetChatroomMessages$getChatroomMessages(
          text: response.text,
          createdAt: response.createdAt,
          chatroomId: response.chatroomId,
          contentType: Enum$ContentType.TEXT,
          kind: response.kind,
          messageId: response.messageId,
        );
        AppLogger.info(
          'New chat message received: ${newMessages.text}',
        );
        state = state.copyWith(
          messagesList: List.from(state.messagesList ?? [])..add(newMessages),
        );
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (scrollController.hasClients) {
            scrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
        AppLogger.info(
          'New message received: ${state.messagesList?.length} total messages',
        );
      },
      onError: (dynamic error) {
        AppLogger.error('Error in chat subscription: $error');
      },
      onDone: () {
        AppLogger.info('Chat subscription closed');
      },
    );
  }
}

final chatPageViewModelProvider =
    StateNotifierProvider.autoDispose<ChatPageViewmodel, ChatPageState>((ref) {
  final chatService = ref.read(graphqlChatServiceProvider);
  return ChatPageViewmodel(
    chatService,
  );
});
