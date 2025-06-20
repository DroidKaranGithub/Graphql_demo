import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/create_my_avatar_state.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

class CreateMyAvatarViewmodel extends StateNotifier<CreateMyAvatarState> {
  CreateMyAvatarViewmodel() : super(const CreateMyAvatarState()) {
    _init();
  }
  final ScrollController scrollController = ScrollController();
  late VideoPlayerController controller;

  final controller1 = TextEditingController();
  final controller2 = TextEditingController();

  final focusNode1 = FocusNode();
  final focusNode2 = FocusNode();

  void _init() {
    initVideoPlayer();
  }

  void selectFileClick() {
    state = state.copyWith(isFileSelectClick: !state.isFileSelectClick);
  }

  void createAvatarSteps(int index) {
    scrollToTop();
    state = state.copyWith(createAvatarStep: index);
  }

  void scrollToTop() {
    scrollController.animateTo(
      0, // Top of the list
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Future<void> initVideoPlayer() async {
    controller = VideoPlayerController.asset(ImageConst.videoCallDemo);
    await controller.initialize();
    await controller.setLooping(true);

    state = state.copyWith(isVideoInitialized: true);
  }

  Future<void> startVideo() async {
    if (controller.value.isPlaying) {
      await controller.pause();
    } else {
      await controller.play();
    }
    state = state.copyWith(isPlaying: controller.value.isPlaying);
  }

  Future<void> stopVideo() async {
    await controller.pause();
    state = state.copyWith(isPlaying: controller.value.isPlaying);
  }

  void disposeFields() {
    controller1.dispose();
    controller2.dispose();

    focusNode1.dispose();
    focusNode2.dispose();

    scrollController.dispose();
  }
}

final createMyAvatarViewmodelProvider =
    StateNotifierProvider<CreateMyAvatarViewmodel, CreateMyAvatarState>((ref) {
  final viewmodel = CreateMyAvatarViewmodel();
  ref.onDispose(viewmodel.disposeFields);
  return viewmodel;
});
