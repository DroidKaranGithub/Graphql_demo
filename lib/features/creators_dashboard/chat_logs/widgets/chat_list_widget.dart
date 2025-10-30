import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/chat_logs_chat_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/widgets/flagged_dialogue.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatListWidget extends ConsumerWidget {
  const ChatListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(chatPageViewModelProvider.notifier);
    final state = ref.watch(chatPageViewModelProvider);

    final messages = ref
        .watch(
          chatPageViewModelProvider.select(
            (state) => state.messagesList!,
          ),
        )
        .reversed
        .toList();

    return Expanded(
      child: state.isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            )
          : messages.isEmpty
              ? Center(
                  child: Text(
                    'No chat messages found',
                    style: size18W700(
                      textColor: Colors.white,
                    ),
                  ),
                )
              : ListView.builder(
                  clipBehavior: Clip.none,
                  controller: vm.scrollController,
                  reverse: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  shrinkWrap: true,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    // final playerController = PlayerController()
                    //   ..preparePlayer(path: msg.audioFile ?? '');

                    return Stack(
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                            debugPrint(
                              'Message tapped: ${msg.text} And Index: $index',
                            );
                            ref
                                .read(selectedMessageProvider.notifier)
                                .state = ref
                                        .read(selectedMessageProvider.notifier)
                                        .state ==
                                    null
                                ? msg
                                : null;
                          },
                          child: Column(
                            children: [
                              Align(
                                alignment:
                                    msg.kind == Enum$ChatroomMessageKind.USER
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // if (ref.watch(selectedMessageProvider)
                                    //== msg &&
                                    //     msg?.kind == 'USER' &&
                                    //     !msg.isFlagged)
                                    if (ref.watch(selectedMessageProvider) ==
                                            msg &&
                                        msg.kind ==
                                            Enum$ChatroomMessageKind.USER)
                                      IconButton(
                                        tooltip: LocalizationService.translate(
                                          'flagged_message_icons',
                                        ),
                                        onPressed: () {
                                          showAdaptiveDialog<void>(
                                            context: context,
                                            builder: (context) => FlaggedDialog(
                                              index: index,
                                              message: msg,
                                            ),
                                          );
                                        },
                                        icon: const Icon(Icons.flag_outlined),
                                      ),
                                    if (msg.contentType ==
                                        Enum$ContentType.TEXT)
                                      Container(
                                        margin: const EdgeInsets.symmetric(
                                          vertical: 6,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 2,
                                        ),
                                        constraints:
                                            const BoxConstraints(maxWidth: 300),
                                        decoration: BoxDecoration(
                                          color: msg.kind ==
                                                  Enum$ChatroomMessageKind.USER
                                              ? ColorConst.fontAppColor
                                              : ColorConst.receiverBubbleColor,
                                          borderRadius: BorderRadius.only(
                                            topLeft: const Radius.circular(12),
                                            topRight: const Radius.circular(12),
                                            bottomRight: msg.kind !=
                                                    Enum$ChatroomMessageKind
                                                        .USER
                                                ? const Radius.circular(12)
                                                : Radius.zero,
                                            // ignore: lines_longer_than_80_chars
                                            bottomLeft: msg.kind ==
                                                    Enum$ChatroomMessageKind
                                                        .USER
                                                ? const Radius.circular(12)
                                                : Radius.zero,
                                          ),
                                        ),
                                        child: Text(
                                          msg.text ?? '',
                                          style: size14W400(
                                            textColor: Colors.white,
                                            lineHeight: 2.29,
                                          ),
                                        ),
                                      ),
                                    // else
                                    //   Container(
                                    //     margin: const EdgeInsets.symmetric
                                    //(vertical: 5),
                                    //     padding: const EdgeInsets.symmetric(
                                    //       horizontal: 12,
                                    //       vertical: 8,
                                    //     ),
                                    //     // constraints: const BoxConstraints(maxWidth:
                                    //     // 300),
                                    //     decoration: BoxDecoration(
                                    //       color: msg.isSender
                                    //           ? ColorConst.fontAppColor
                                    //           : ColorConst.receiverBubbleColor,
                                    //       borderRadius: BorderRadius.only(
                                    //         topLeft: const Radius.circular(16),
                                    //         topRight: const Radius.circular(16),
                                    //         bottomRight: !msg.isSender
                                    //             ? const Radius.circular(16)
                                    //             : Radius.zero,
                                    //         bottomLeft: msg.isSender
                                    //             ? const Radius.circular(16)
                                    //             : Radius.zero,
                                    //       ),
                                    //     ),
                                    //     child: Row(
                                    //       children: [
                                    //         GestureDetector(
                                    //           behavior: HitTestBehavior.translucent,
                                    //           onTap: vm.toggleAudioMessagePlaying,
                                    //           child: Container(
                                    //             width: 51,
                                    //             height: 51,
                                    //             decoration: BoxDecoration(
                                    //               color: ColorConst.gradientColor2,
                                    //               borderRadius: BorderRadius.circular(30),
                                    //             ),
                                    //             child: Container(
                                    //               width: 50,
                                    //               height: 50,
                                    //               decoration: BoxDecoration(
                                    //                 color: ColorConst.btnBgColor
                                    //                     .withValues(alpha: 0.50),
                                    //                 borderRadius:
                                    //                     BorderRadius.circular(30),
                                    //               ),
                                    //               child: GestureDetector(
                                    //                 behavior: HitTestBehavior.translucent,
                                    //                 onTap: vm.toggleAudioMessagePlaying,
                                    //                 child: Icon(
                                    //                   state.isAudioMessagePlaying
                                    //                       ? Icons.pause
                                    //                       : Icons.play_arrow_sharp,
                                    //                   color: Colors.white,
                                    //                   size: 35,
                                    //                 ),
                                    //               ),
                                    //             ),
                                    //           ),
                                    //         ),
                                    //         const SizedBox(
                                    //           width: 10,
                                    //         ),
                                    //         AudioFileWaveforms(
                                    //           size: const Size(200, 40),
                                    //           playerController: playerController,
                                    //           // waveformType: WaveformType.fitWidth,
                                    //           playerWaveStyle: const PlayerWaveStyle(
                                    //             fixedWaveColor: Colors.white,
                                    //             liveWaveColor: Colors.blueAccent,
                                    //             spacing: 6,
                                    //           ),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //   ),
                                    // if (ref.watch(selectedMessageProvider)
                                    //== msg &&
                                    //     !msg.isSender &&
                                    //     !msg.isFlagged)
                                    //   IconButton(
                                    //     tooltip: LocalizationService.translate(
                                    //       'flagged_message_icons',
                                    //     ),
                                    //     onPressed: () {
                                    //       showAdaptiveDialog<void>(
                                    //         context: context,
                                    //         builder: (context) => FlaggedDialog(
                                    //           index: index,
                                    //           message: msg,
                                    //         ),
                                    //       );
                                    //     },
                                    //     icon: const Icon(Icons.flag_outlined),
                                    //   ),
                                  ],
                                ),
                              ),
                              // if (msg.isFlagged)
                              //   Align(
                              //     alignment: msg.isSender
                              //         ? Alignment.centerRight
                              //         : Alignment.centerLeft,
                              //     child: Row(
                              //       mainAxisSize: MainAxisSize.min,
                              //       children: [
                              //         Icon(
                              //           Icons.warning_amber_rounded,
                              //           size: 16,
                              //           color: Colors.white.withValues(
                              //             alpha: 0.50,
                              //           ),
                              //         ),
                              //         const SizedBox(
                              //           width: 5,
                              //         ),
                              //         Text(
                              //           'Flagged',
                              //           style: size10W400(
                              //             textColor: Colors.white.withValues(
                              //               alpha: 0.50,
                              //             ),
                              //             lineHeight: 1.60,
                              //             letterSpacing: 0.28,
                              //           ),
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // if (ref.watch(selectedMessageProvider) == msg &&
                              //     msg.isSender)
                              //   Align(
                              //     alignment: Alignment.centerRight,
                              //     child: TextButton.icon(
                              //       onPressed: () {},
                              //       icon: SvgPicture.asset(
                              //         semanticsLabel: LocalizationService.translate(
                              //           'Suggest_message_icon',
                              //         ),
                              //         ImageConst.frameIcon,
                              //       ),
                              //       label: GestureDetector(
                              //         behavior: HitTestBehavior.translucent,
                              //         onTap: () {
                              //           vm.isSuggestionClicked(
                              //             isClicked: !state.isSuggestionClick,
                              //           );
                              //         },
                              //         child: Text(
                              //           'How I’d Say It',
                              //           style: size14W400(
                              //             textColor: Colors.white,
                              //             lineHeight: 2.28,
                              //             letterSpacing: 0.28,
                              //           ),
                              //         ),
                              //       ),
                              //     ),
                              //   ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
    );
  }
}
