import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/chat_list_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/shimmer_effect/chat_list_shimmer.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChatListPage extends ConsumerWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(chateViewModelProvider.notifier);
    final state = ref.watch(chateViewModelProvider);

    // ✅ Filtering based on search text
    final filteredList = state.newGetChatRoomList?.where((item) {
      final lowerQuery = state.searchText.toLowerCase();
      final nameMatch = item.title?.toLowerCase().contains(lowerQuery) ?? false;
      final name1Match =
          item.subtitle?.toLowerCase().contains(lowerQuery) ?? false;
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
                  : state.newGetChatRoomList == null ||
                          state.newGetChatRoomList!.isEmpty
                      ? Center(
                          child: Text(
                            'No Chats found',
                            style: size18W700(
                              textColor: Colors.white,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredList?.length,
                          itemBuilder: (context, index) {
                            final chatListData = filteredList?[index];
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
                                      imageUrl: chatListData?.displayPictureUrl,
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
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      chatListData?.title ?? '',
                                                      style: size14W700(
                                                        textColor: Colors.white,
                                                        lineHeight: 1.28,
                                                      ),
                                                    ),
                                                    // const SizedBox(
                                                    //   width: 5,
                                                    // ),
                                                    // Text(
                                                    //   chatListData
                                                    //.subtitle ??
                                                    //       '',
                                                    //   style: size14W500(
                                                    //     textColor: ColorConst
                                                    //         .fontAppColor,
                                                    //     lineHeight: 1.28,
                                                    //   ),
                                                    // ),
                                                  ],
                                                ),
                                              ),
                                              // Text(
                                              //   filteredList[index]
                                              //.time ?? '',
                                              //   style: size14W700(
                                              //     textColor:
                                              //         ColorConst.labelColor,
                                              //     letterSpacing: 0.28,
                                              //   ),
                                              // ),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            "@${chatListData?.subtitle ?? ''}",
                                            style: size14W500(
                                              textColor:
                                                  ColorConst.fontAppColor,
                                              lineHeight: 1.28,
                                            ),
                                          ),
                                          // Text(
                                          //   maxLines: 1,
                                          //   overflow: TextOverflow.ellipsis,
                                          //   filteredList[index]
                                          //.lastMessage ??
                                          //       '',
                                          //   style: size14W500(
                                          //     textColor: Colors.white
                                          //         .withValues(alpha: 0.5),
                                          //     lineHeight: 1.28,
                                          //   ),
                                          // ),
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
