import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/user_looks_profile_page/widgets/look_selector_bottom_sheet.dart';
import 'package:flutter_avatar_connex/features/video_audio_call_page/call_page_widget/round_border_widget.dart';
import 'package:flutter_avatar_connex/features/video_audio_call_page/call_page_widget/round_gradient_widget.dart';
import 'package:flutter_avatar_connex/features/video_audio_call_page/video_audi_call_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
 
class VidoeCallPage extends ConsumerStatefulWidget {
  const VidoeCallPage({
    required this.chatDataList,
    super.key,
  });
  final ChatDataList chatDataList;
 
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _VideoCallPageState();
}
 
class _VideoCallPageState extends ConsumerState<VidoeCallPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(videoAudiCallViewModelProvider.notifier).initVideoPlayer();
    });
  }
 
  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(videoAudiCallViewModelProvider.notifier);
    final state = ref.watch(videoAudiCallViewModelProvider);
 
    final duration = state.callDuration;
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
 
    return Scaffold(
      backgroundColor: ColorConst.appBarBgColor,
      body: Stack(
        children: [
          if (state.videoCamOn)
            Stack(
              children: [
                if (viewModel.controller.value.isInitialized)
                  SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: viewModel.controller.value.size.width,
                        height: viewModel.controller.value.size.height,
                        child: VideoPlayer(viewModel.controller),
                      ),
                    ),
                  )
                else
                  Container(),
                Positioned(
                  top: 50,
                  right: 16,
                  left: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: 88,
                        width: 56,
                        child: ClipRRect(
                          child: Image.asset(ImageConst.demoVideoImage),
                        ),
                      ),
                      Text(
                        '$minutes:$seconds',
                        style: size32W600(
                          textColor: Colors.white.withValues(alpha: 0.5),
                          lineHeight: 1.5,
                        ),
                      ),
                      Column(
                        children: [
                          SvgPicture.asset(
                            semanticsLabel: LocalizationService.translate(
                          'credits_icon',
                        ),
                            ImageConst.roundStarIcons,
                            height: 35,
                            width: 35,
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              // viewModel.resetTimer();
                              // viewModel.controller.pause();
                              // context.push(
                              //   RoutePath.usersLooksProfilePage,
                              //   extra: widget.chatDataList,
                              // );
                              _showLookSelector(context);
                            },
                            child: SvgPicture.asset(
                              semanticsLabel: LocalizationService.translate(
                          'choose_look_icon',
                        ),
                              ImageConst.chooseLookIcon,
                              height: 35,
                              width: 35,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            )
          else
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ).copyWith(top: 70),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        width: 58,
                      ),
                      Text(
                        state.timerRunning
                            ? '$minutes:$seconds'
                            : LocalizationService.translate('dialing'),
 
                        style: size32W600(
                          textColor: Colors.white.withValues(alpha: 0.5),
                          lineHeight: 1.5,
                        ),
                      ),
                      SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                          'credits_icon',
                        ),
                        ImageConst.roundStarIcons,
                        height: 35,
                        width: 35,
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    GradientBorderAvatar(
                      height: 80,
                      width: 80,
                      imageUrl: widget.chatDataList.image,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.chatDataList.name ?? '',
                      style: size32W600(
                        textColor: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 50,
                ),
              ],
            ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 25,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {},
                  child: const RoundBorderWidget(
                    svgIcon: ImageConst.chatBubbleCllIcons,
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    viewModel
                      ..videoCamIconClick()
                      ..startVideo();
                  },
                  child: RoundBorderWidget(
                    svgIcon: state.videoCamOn
                        ? ImageConst.videoCamIcon
                        : ImageConst.videoCamOffIcons,
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: viewModel.micIconClick,
                  child: RoundBorderWidget(
                    icon:
                        state.micOff ? Icons.mic_off_outlined : Icons.mic_none,
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: viewModel.speakerIconClick,
                  child: RoundBorderWidget(
                    icon: state.speakerOff
                        ? Icons.volume_off_outlined
                        : Icons.volume_up_outlined,
                  ),
                ),
                GestureDetector(
                   behavior: HitTestBehavior.translucent,
                  onTap: () {
                    viewModel.resetTimer();
                    viewModel.controller.pause();
                    context.pop();
                  },
                  child: const RoundGradientWidget(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
 
  void _showLookSelector(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white.withValues(alpha: 0.5),
      barrierColor: ColorConst.appBgColor.withValues(alpha: 0.2),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (context) => const LookSelectorBottomSheet(),
    );
  }
}
