import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/chat_list_viewmodel.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ChatLogsPage extends ConsumerWidget {
  const ChatLogsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(chateViewModelProvider.notifier);
    final state = ref.watch(chateViewModelProvider);
    final chatList = <ChatDataList>[
      ChatDataList(
        id: '',
        image: ImageConst.david,
        name: 'David Jones',
        lastMessage: 'I’m looking forward to it!',
        time: '15m',
      ),
      ChatDataList(
        id: '',
        image: ImageConst.andrew,
        name: 'Andrew Walker',
        lastMessage: 'I’ve always preferred whiskey.',
        time: '1h',
      ),
      ChatDataList(
        id: '',
        image: ImageConst.tom,
        name: 'Tom O’Sullivan',
        lastMessage: 'Definitely ready for a long weekend.',
        time: '5h',
      ),
      ChatDataList(
        id: '',
        image: ImageConst.penny,
        name: 'Penny Nichols',
        lastMessage: 'Oh really? ',
        time: '1d',
      ),
      ChatDataList(
        id: '',
        image: ImageConst.sean,
        name: 'Sean Smith',
        lastMessage: 'What’s your favorite part of California?',
        time: '1d',
      ),
      ChatDataList(
        id: '',
        image: ImageConst.christian,
        name: 'Christina Black',
        lastMessage: '''
Tell me what was your last vacation like? Where did you go? Please answer with a voice message using the microphone icon.''',
        time: '2d',
      ),
    ];

    // ✅ Filtering based on search text
    final filteredList = chatList.where((item) {
      final lowerQuery = state.searchText.toLowerCase();
      final nameMatch = item.name?.toLowerCase().contains(lowerQuery) ?? false;
      final name1Match = item.name?.toLowerCase().contains(lowerQuery) ?? false;
      return nameMatch || name1Match;
    }).toList();
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                     semanticsLabel: LocalizationService.translate(
                          'avatar_connex_logo',
                        ),
                    ImageConst.avatarConnexLogo,
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                          'notification_icon',
                        ),
                        ImageConst.notificationsReadIcon,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      const GradientBorderAvatar(
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Divider(
              color: ColorConst.lineBgColor,
              height: 2,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                       semanticsLabel: LocalizationService.translate(
                          'chat_logs_text_logo',
                        ),
                    ImageConst.chatLogsLogo,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () {
                      context.pop();
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: ColorConst.lineBgColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              color: ColorConst.lineBgColor,
              height: 2,
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                focusNode: viewModel.searchFocusNode,
                controller: viewModel.searchChatController,
                textInputAction: TextInputAction.done,
                textAlignVertical: TextAlignVertical.center,
                style: const TextStyle(color: Colors.white),
                onTap: () {},
                onChanged: (value) {
                  viewModel.onSearchTextChanged();
                },
                onSubmitted: (value) {
                  viewModel.submitSearch(isSubmitted: true);
                },
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Search',
                  hintStyle: size14W400(
                    textColor: ColorConst.lineBgColor,
                    lineHeight: 1.29,
                    letterSpacing: 0.28,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: ColorConst.lineBgColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: ColorConst.lineBgColor,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: ColorConst.lineBgColor,
                    ),
                  ),
                  prefixIcon: const Icon(
                    Icons.search_sharp,
                    color: ColorConst.lineBgColor,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      viewModel.pickDateRange(context);
                    },
                    behavior: HitTestBehavior.translucent,
                    child: const Icon(
                      Icons.calendar_month_outlined,
                      color: ColorConst.lineBgColor,
                    ),
                  ),
                ),
              ),
            ),
            if (state.isDateSearch)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                     behavior: HitTestBehavior.translucent,
                    onTap: viewModel.clearSearchFocus,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Text(
                        'Clear Search',
                        style: size14W400(
                          textColor: ColorConst.labelColor,
                          letterSpacing: 0.28,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                            context.push(
                              RoutePath.chatLogsChatPage,
                              extra: filteredList[index],
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            margin: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: const BoxDecoration(
                              color: ColorConst.cardBgColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(
                                  8,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        filteredList[index].image ?? '',
                                        height: 60,
                                        width: 60,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              filteredList[index].name ?? '',
                                              style: size14W700(
                                                textColor:
                                                    Colors.white.withValues(
                                                  alpha: 0.5,
                                                ),
                                                letterSpacing: 0.28,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Text(
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              filteredList[index].lastMessage ??
                                                  '',
                                              style: size14W400(
                                                textColor:
                                                    Colors.white.withValues(
                                                  alpha: 0.5,
                                                ),
                                                lineHeight: 1.28,
                                                letterSpacing: 0.28,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  filteredList[index].time ?? '',
                                  style: size14W700(
                                    textColor: ColorConst.gradientColor2,
                                    letterSpacing: 0.28,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const BottomPartWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
