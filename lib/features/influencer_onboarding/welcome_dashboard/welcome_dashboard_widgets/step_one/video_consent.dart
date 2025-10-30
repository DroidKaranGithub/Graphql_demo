import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class VideoConsentWidget extends ConsumerStatefulWidget {
  const VideoConsentWidget({super.key});

  @override
  ConsumerState<VideoConsentWidget> createState() => _VideoConsentWidgetState();
}

class _VideoConsentWidgetState extends ConsumerState<VideoConsentWidget> {
  Timer? _timer;
  int _elapsedSeconds = 0;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _elapsedSeconds = 0);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _elapsedSeconds += 1);
    });
  }

  void _stopTimer({bool reset = false}) {
    _timer?.cancel();
    if (reset && mounted) {
      setState(() => _elapsedSeconds = 0);
    }
  }

  String _format(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    final dashBoardState = ref.watch(dashboardViewModelProvider);

    // Trigger camera init if needed
    if (vm.controller == null || !vm.controller!.value.isInitialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        vm.initCamera();
      });
    }
    if (state.isRecording && (_timer == null || !_timer!.isActive)) {
      _startTimer();
    } else if (!state.isRecording && (_timer?.isActive ?? false)) {
      _stopTimer();
    }
    if (state.isRecordingStop && !state.isRecording) {
      // stop and keep the final value for preview
      _stopTimer();
    }

    // init camera and consent text once
    if (vm.controller == null || !vm.controller!.value.isInitialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        vm.initCamera();
      });
    }
    if (!state.isConsentLoading && state.consentText == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        try {
          await vm.createConsent();
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                behavior: SnackBarBehavior.floating,
                content: Text('Failed to load consent: $e'),
              ),
            );
          }
        }
      });
    }

    Future<void> onPrimaryPressed() async {
      if (!state.isRecording && !state.isRecordingStop) {
        await vm.startRecording();
      } else if (state.isRecording) {
        await vm.stopRecording();
      }
    }

    Future<void> onUpload(BuildContext context) async {
      final userId = dashBoardState.newLoginUserData?.id;
      if (userId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text('User not loaded. Please sign in again.'),
          ),
        );
        return;
      }

      await vm.stopPalying();
      // await vm.uploadVideo(userId: userId);
      final resp = await vm.uploadVideo(userId: userId);
      if (context.mounted) {
        vm
          ..goToMainStep(1)
          ..nextSubStep(2);
        await context.push(RoutePath.consentVideoCompletedPage);
      }
      if (resp['error'] != null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text(resp['error'].toString()),
            ),
          );
        }

        return;
      }
    }

    // if (!state.isConsentLoading && state.consentText == null) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) async {
    //     try {
    //       await vm.createConsent();
    //     } catch (e) {
    //       if (context.mounted) {
    //         ScaffoldMessenger.of(context).showSnackBar(
    //           SnackBar(content: Text('Failed to load consent: $e')),
    //         );
    //       }
    //     }
    //   });
    // }

    return Scaffold(
      backgroundColor: const Color(0xFF08021E),
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        // leading: IconButton(
        //   tooltip: LocalizationService.translate('back_arrow'),
        //   onPressed: () {
        //     context.pop();
        //   },
        //   icon:Icon(
        //     semanticLabel: LocalizationService.translate('back_arrow'),
        //     Icons.arrow_back,
        //     color: Colors.white,
        //   ),
        // ),
        centerTitle: true,
        title: Text(
          LocalizationService.translate('Video Consent'),
          style: size14W700(
            textColor: Colors.white,
            letterSpacing: 0.28,
          ),
        ),
        // title: SvgPicture.asset(
        //   ImageConst.appBarLogo,
        // ),
        actions: [
          IconButton(
            onPressed: () {
              vm
                ..goToMainStep(1)
                ..nextSubStep(1);
              context.pop();
            },
            icon: const Icon(
              Icons.close,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: AbsorbPointer(
        absorbing: state.isLoading,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // GestureDetector(
                //   behavior: HitTestBehavior.translucent,
                //   onTap: () {
                //     vm
                //       ..goToMainStep(0)
                //       ..previousSubStep(0);
                //   },
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(vertical: 16),
                //     child: Align(
                //       alignment: Alignment.centerLeft,
                //       child: Row(
                //         mainAxisSize: MainAxisSize.min,
                //         children: [
                //           const Icon(
                //             Icons.arrow_back_rounded,
                //             color: ColorConst.labelColor,
                //           ),
                //           const SizedBox(
                //             width: 10,
                //           ),
                //           Text(
                //             'Back to Setup',
                //             style: size14W400(
                //               textColor: ColorConst.labelColor,
                //               lineHeight: 1.29,
                //               letterSpacing: 0.28,
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
                const SizedBox(
                  height: 10,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 2,
                  ),
                  // child: Row(
                  //   children: [
                  //     Expanded(
                  //       child: Container(
                  //         height: 5,
                  //         decoration: const BoxDecoration(
                  //           color: Colors.white,
                  //           borderRadius: BorderRadius.all(
                  //             Radius.circular(12),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //     const SizedBox(
                  //       width: 10,
                  //     ),
                  //     Expanded(
                  //       child: Container(
                  //         height: 5,
                  //         decoration: BoxDecoration(
                  //           color: Colors.white.withValues(
                  //             alpha: 0.5,
                  //           ),
                  //           borderRadius: const BorderRadius.all(
                  //             Radius.circular(12),
                  //           ),
                  //         ),
                  //         child: FractionallySizedBox(
                  //           alignment: Alignment.centerLeft,
                  //           widthFactor: state.progress.clamp(0.0, 1.0),
                  //           child: Container(
                  //             decoration: BoxDecoration(
                  //               color: Colors.white,
                  //               borderRadius: BorderRadius.circular(12),
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ),
                const SizedBox(
                  height: 10,
                ),

                Visibility(
                  visible: !state.isRecording && !state.isRecordingStop,
                  child: Text(
                    '''
      Press record and read the following consent agreement statement:''',
                    style: size16W400(
                      textColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  state.consentText ?? '',
                  //           '''
                  // “I, Ruby, hereby consent and allow AvatarConnex
                  //and HeyGen to use video footage of me, along with
                  //other information about me, to build an avatar for
                  // use on the AvatarConnex platform.”''',
                  style: size18W700(
                    textColor: Colors.white,
                    letterSpacing: 0.28,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 1,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        // height: MediaQuery.of(context).size.height/2,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Camera / Video preview with controls overlaid
                            SizedBox(
                              width: double.infinity,
                              height: MediaQuery.sizeOf(context).width * 1.19,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // preview
                                  Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.black,
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: (state.isRecordingStop &&
                                              state.videoPlayerController !=
                                                  null)
                                          ? AspectRatio(
                                              aspectRatio: state
                                                  .videoPlayerController!
                                                  .value
                                                  .aspectRatio,
                                              child: VideoPlayer(
                                                state.videoPlayerController!,
                                              ),
                                            )
                                          : (vm.controller != null &&
                                                  vm.controller!.value
                                                      .isInitialized)
                                              ? CameraPreview(vm.controller!)
                                              : const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                ),
                                    ),
                                  ),

                                  // timer chip while recording

                                  // round record/stop button (center bottom) during capture/preview
                                  // if (!state
                                  //     .isRecordingStop) // hide when showing upload/retake

                                  // Positioned(
                                  //   bottom: 30,
                                  //   child: RecordButton(
                                  //     recording: state.isRecording,
                                  //     recordingInnerInset: 30,
                                  //     disabled: state.isLoading ||
                                  //         !(vm.controller?.value.isInitialized ??
                                  //             false),
                                  //     onTap: _onPrimaryPressed,
                                  //   ),
                                  // ),
                                  Positioned(
                                    bottom: 30,
                                    left: 16,
                                    right: 16,
                                    child: AnimatedSwitcher(
                                      duration:
                                          const Duration(milliseconds: 220),
                                      switchInCurve: Curves.easeOut,
                                      switchOutCurve: Curves.easeIn,
                                      child: state.isRecordingStop
                                          // === after recording: show you
                                          //r buttons
                                          //in same place ===
                                          ? Column(
                                              key: const ValueKey('actions'),
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                // Upload
                                                GestureDetector(
                                                  behavior: HitTestBehavior
                                                      .translucent,
                                                  onTap: () {
                                                    state.videoPlayerController!
                                                        .pause();
                                                    if (!state.isLoading) {
                                                      onUpload(context);
                                                    }
                                                    debugPrint('click');
                                                  },
                                                  child: Container(
                                                    width: double.infinity,
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        8,
                                                      ),
                                                      color: state.isLoading
                                                          ? Colors.grey
                                                          : ColorConst
                                                              .btnBgColor,
                                                      gradient: state.isLoading
                                                          ? null
                                                          : const LinearGradient(
                                                              colors: [
                                                                ColorConst
                                                                    .gradientColor1,
                                                                ColorConst
                                                                    .gradientColor2,
                                                              ],
                                                            ),
                                                    ),
                                                    child: Center(
                                                      child: state.isLoading
                                                          ? const SizedBox(
                                                              width: 24,
                                                              height: 24,
                                                              child:
                                                                  CircularProgressIndicator(
                                                                color: Colors
                                                                    .white,
                                                                strokeWidth: 2,
                                                              ),
                                                            )
                                                          : Text(
                                                              'Upload',
                                                              style: size18W700(
                                                                textColor:
                                                                    Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 12),
                                                // Retake
                                                GestureDetector(
                                                  behavior: HitTestBehavior
                                                      .translucent,
                                                  onTap: () async {
                                                    await vm.cancelAndRetry();
                                                    _stopTimer(reset: true);
                                                  },
                                                  child: Container(
                                                    width: double.infinity,
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                      color: ColorConst
                                                          .btnBgColor
                                                          .withValues(
                                                        alpha: 0.15,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        8,
                                                      ),
                                                      border: Border.all(
                                                        color: Colors.white
                                                            .withValues(
                                                          alpha: 0.25,
                                                        ),
                                                      ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        'Retake Video',
                                                        style: size18W700(
                                                          textColor:
                                                              Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          // === while recording / before start: show round button ===
                                          : Center(
                                              key: const ValueKey('record'),
                                              child: RecordButton(
                                                recording: state.isRecording,
                                                recordingInnerInset: 30,
                                                disabled: state.isLoading ||
                                                    !(vm.controller?.value
                                                            .isInitialized ??
                                                        false),
                                                onTap: onPrimaryPressed,
                                              ),
                                            ),
                                    ),
                                  ),

                                  if (state.isRecording)
                                    Positioned(
                                      bottom: 6,
                                      // right: 16,
                                      child: _TimerChip(
                                        text: _format(_elapsedSeconds),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            // const SizedBox(height: 10),
                            // if (!state.isRecording && state.isRecordingStop)
                            //                                 Column(
                            //                                   children: [
                            //                                     // Upload
                            //                                     GestureDetector(
                            //                                       behavior: HitTestBehavior.translucent,
                            //                                       onTap: state.isLoading ? null : _onUpload,
                            //                                       child: Container(
                            //                                         width: double.infinity,
                            //                                         height: 50,
                            //                                         decoration: BoxDecoration(
                            //                                           borderRadius:
                            //                                               BorderRadius.circular(8),
                            //                                           color: state.isLoading
                            //                                               ? Colors.grey
                            //                                               : ColorConst.btnBgColor,
                            //                                           gradient: state.isLoading
                            //                                               ? null
                            //                                               : const LinearGradient(
                            //                                                   colors: [
                            //                                                     ColorConst.gradientColor1,
                            //                                                     ColorConst.gradientColor2
                            //                                                   ],
                            //                                                 ),
                            //                                         ),
                            //                                         child: Center(
                            //                                           child: state.isLoading
                            //                                               ? const SizedBox(
                            //                                                   width: 24,
                            //                                                   height: 24,
                            //                                                   child:
                            //                                                       CircularProgressIndicator(
                            //                                                           color: Colors.white,
                            //                                                           strokeWidth: 2),
                            //                                                 )
                            //                                               : Text('Upload',
                            //                                                   style: size18W700(
                            //                                                       textColor: Colors.white)),
                            //                                         ),
                            //                                       ),
                            //                                     ),
                            //                                     const SizedBox(height: 12),
                            //                                     // Retake
                            //                                     GestureDetector(
                            //                                       behavior: HitTestBehavior.translucent,
                            //                                       onTap: () async {
                            //                                         await vm.cancelAndRetry();
                            //                                         _stopTimer(reset: true);
                            //                                       },
                            //                                       child: Container(
                            //                                         width: double.infinity,
                            //                                         height: 50,
                            //                                         decoration: BoxDecoration(
                            //                                           color: ColorConst.btnBgColor
                            //                                               .withOpacity(0.15),
                            //                                           borderRadius:
                            //                                               BorderRadius.circular(8),
                            //                                           border: Border.all(
                            //                                               color: Colors.white
                            //                                                   .withOpacity(0.25)),
                            //                                         ),
                            //                                         child: Center(
                            //                                             child: Text('Retake Video',
                            //                                                 style: size18W700(
                            //                                                     textColor: Colors.white))),
                            //                                       ),
                            //                                     ),
                            //                                   ],
                            //                                 ),
                            // ACTIONS AFTER RECORDING STOPPED (preview)
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TimerChip extends StatefulWidget {
  const _TimerChip({required this.text});
  final String text;

  @override
  State<_TimerChip> createState() => _TimerChipState();
}

class _TimerChipState extends State<_TimerChip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _blink = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FadeTransition(
          opacity: _blink.drive(Tween(begin: 0.3, end: 1)),
        ),
        const SizedBox(width: 8),
        Text(
          widget.text,
          style: size16W600(
            textColor: Colors.white,
          ),
        ),
      ],
    );
  }
}

/// Circular record button that toggles between record and stop
// class _RecordButton extends StatelessWidget {
//   const _RecordButton({required this.isRecording, required this.disabled});

//   final bool isRecording;
//   final bool disabled;

//   @override
//   Widget build(BuildContext context) {
//     // final double outer = 74;
//     // final double inner = 58;

//     final double outer = 54;
//     final double inner = 45;

//     return Opacity(
//       opacity: disabled ? 0.6 : 1,
//       child: Container(
//         width: outer,
//         height: outer,
//         decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
//         alignment: Alignment.center,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 180),
//           width: inner,
//           height: inner,
//           decoration: BoxDecoration(
//             color: Colors.red,
//             shape: isRecording ? BoxShape.rectangle : BoxShape.circle,
//             borderRadius: isRecording ? BorderRadius.circular(12) : null,
//           ),
//         ),
//       ),
//     );
//   }
// }

class RecordButton extends StatelessWidget {
  const RecordButton({
    super.key,
    required this.recording,
    this.onTap,
    this.disabled = false,
    // this.size = 76,
    this.size = 66,
    this.ringWidth = 4,
    this.idleInnerInset = 18, // center size when idle
    this.recordingInnerInset = 12, // center size when recording (red square)
  });

  final bool recording;
  final VoidCallback? onTap;
  final bool disabled;
  final double size;
  final double ringWidth;

  // New: control center size
  final double idleInnerInset;
  final double recordingInnerInset;

  @override
  Widget build(BuildContext context) {
    const ring2Inset = 8.0;
    final innerInset = recording ? recordingInnerInset : idleInnerInset;

    return GestureDetector(
      onTap: disabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: disabled ? 0.6 : 1,
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: ringWidth),
                ),
              ),
              Container(
                width: size - ring2Inset,
                height: size - ring2Inset,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.45),
                    width: 2,
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                curve: Curves.easeOut,
                width: size - innerInset,
                height: size - innerInset,
                decoration: BoxDecoration(
                  color: recording ? Colors.red : Colors.white,
                  shape: recording ? BoxShape.rectangle : BoxShape.circle,
                  // borderRadius: recording ? BorderRadius.circular(10) : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
