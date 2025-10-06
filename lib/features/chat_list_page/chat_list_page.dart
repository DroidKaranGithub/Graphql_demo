import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/chat_list_viewmodel.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/shimmer_effect/chat_list_shimmer.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChatListPage extends ConsumerWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(chateViewModelProvider.notifier);
    final state = ref.watch(chateViewModelProvider);
    final chatList = <ChatDataList>[
      ChatDataList(
        id: '@rubycollins',
        image: ImageConst.ruby,
        name: 'Ruby Collins',
        lastMessage: 'I’m looking forward to it!',
        time: '15m',
      ),
      ChatDataList(
        id: '@briannathomas',
        image: ImageConst.brianne,
        name: 'Brianna Thomas',
        lastMessage: 'Definitely ready for a long weekend.',
        time: '1h',
      ),
      ChatDataList(
        id: '@emmajones',
        image: ImageConst.emma,
        name: 'Emma Jones',
        lastMessage: '''
I enjoy cooking and kicking back at home and watching a good movie or having a spa day.''',
        time: '30m',
      ),
      ChatDataList(
        id: '@monicagreen',
        image: ImageConst.monica,
        name: 'Monica Green',
        lastMessage: 'I’ve always preferred whiskey.',
        time: '5h',
      ),
      ChatDataList(
        id: '@oliviadiaz',
        image: ImageConst.olivia,
        name: 'Olivia Díaz',
        lastMessage: 'Oh really?',
        time: '1d',
      ),
      ChatDataList(
        id: '@rorysinger',
        image: ImageConst.rory,
        name: 'Rory Singer',
        lastMessage: 'What’s your favorite part of California?',
        time: '1d',
      ),
      ChatDataList(
        id: '@chloebrown',
        image: ImageConst.chloe,
        name: 'Chloe Brown',
        lastMessage: '''
Tell me what was your last vacation like? Where did you go? Please answer with a voice message using the microphone icon.''',
        time: '1d',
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
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: ColorConst.gradientColor2,
                    ),
                    padding: const EdgeInsets.all(1),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        focusNode: viewModel.searchFocusNode,
                        controller: viewModel.searchChatController,
                        textInputAction: TextInputAction.done,
                        onTap: () {},
                        onChanged: (value) {
                          viewModel.onSearchTextChanged();
                        },
                        onSubmitted: (value) {
                          viewModel.submitSearch(isSubmitted: true);
                        },
                        textAlignVertical: TextAlignVertical.center,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.search,
                            color: ColorConst.gradientColor2,
                            size: 23,
                          ),
                          isDense: true,
                          hintText: 'Search',
                          hintStyle: size14W400(
                            textColor: ColorConst.gradientColor2,
                            lineHeight: 1.29,
                            letterSpacing: 0.28,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: state.isLoading
                  ? const ChatListShimmer()
                  : 
                          state.getChatRoomList.isEmpty
                      ? const Center()
                      : ListView.builder(
                          itemCount: state.getChatRoomList.length,
                          itemBuilder: (context, index) {
                            final chatListData = state.getChatRoomList[index];
                            return GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () {
                                context.push(
                                  RoutePath.chatPage,
                                  extra: chatListData,
                                );
                              },
                              child: Container(
                                height: 100,
                                padding: const EdgeInsets.all(20),
                                margin: const EdgeInsets.only(top: 10),
                                decoration: const BoxDecoration(
                                  color: ColorConst.cardBgColor,
                                ),
                                child: Row(
                                  children: [
                                    GradientBorderAvatar(
                                      height: 60,
                                      width: 60,
                                      imageUrl: chatListData.displayPictureUrl,
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    chatListData.title ??
                                                        '',
                                                    style: size14W700(
                                                      textColor: Colors.white,
                                                      lineHeight: 1.28,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text(
                                                    chatListData.subtitle ??
                                                        '',
                                                    style: size14W500(
                                                      textColor: ColorConst
                                                          .fontAppColor,
                                                      lineHeight: 1.28,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                filteredList[index].time ?? '',
                                                style: size14W700(
                                                  textColor:
                                                      ColorConst.labelColor,
                                                  letterSpacing: 0.28,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            filteredList[index].lastMessage ??
                                                '',
                                            style: size14W500(
                                              textColor: Colors.white
                                                  .withValues(alpha: 0.5),
                                              lineHeight: 1.28,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
