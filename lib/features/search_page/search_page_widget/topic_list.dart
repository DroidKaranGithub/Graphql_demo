import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class TopicsList extends ConsumerWidget {
  const TopicsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // mock data
    final topicsListData = <TopicsListData>[
      TopicsListData(
        image: ImageConst.brushLogo,
        name: r'ART $ CULTURE',
      ),
      TopicsListData(
        image: ImageConst.bookLogo,
        name: 'BOOKS',
      ),
      TopicsListData(
        image: ImageConst.skilletLogo,
        name: 'COOKING',
      ),
      TopicsListData(
        image: ImageConst.cottageLogo,
        name: 'HOME',
      ),
    ];
    final vm = ref.watch(searchPageViewModelProvider);
    return ListView.builder(
      clipBehavior: Clip.none,
      scrollDirection: Axis.horizontal,
      itemCount: topicsListData.length,
      itemBuilder: (context, index) {
        return Semantics(
          label: LocalizationService.translate('topics_category_list'),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              gradient: vm.selectedTopicIndex == index
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF9557F1),
                        Color(0xFFFFFFFF),
                      ],
                    )
                  : null,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                ref
                    .read(searchPageViewModelProvider.notifier)
                    .changeTopicIndex(index);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: vm.selectedTopicIndex == index
                      ? ColorConst.btnBgColor
                      : Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child:
                    // index == 0
                    //     ? Center(
                    //         child: Text(
                    //           'All',
                    //           style: size12W900(
                    //             textColor: Colors.white,
                    //             lineHeight: 1.33,
                    //             letterSpacing: 1.2,
                    //           ),
                    //         ),
                    //       )
                    //     :
                    Row(
                  children: [
                    if (index != 0)
                      SvgPicture.asset(
                        topicsListData[index].image ?? '',
                        height: 15,
                        width: 15,
                        semanticsLabel: LocalizationService.translate(
                          'topic_list_icon',
                        ),
                      ),
                    if (index != 0) const SizedBox(width: 10),
                    Text(
                      (topicsListData[index].name ?? '').toUpperCase(),
                      style: size12W900(
                        textColor: Colors.white,
                        lineHeight: 1.33,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// mock data class
class TopicsListData {
  TopicsListData({
    this.image,
    this.name,
  });
  factory TopicsListData.fromJson(String source) =>
      TopicsListData.fromMap(json.decode(source) as Map<String, dynamic>);

  factory TopicsListData.fromMap(Map<String, dynamic> map) {
    return TopicsListData(
      image: map['image'] as String?,
      name: map['name'] as String?,
    );
  }
  String? image;
  String? name;

  TopicsListData copyWith({
    String? image,
    String? name,
  }) {
    return TopicsListData(
      image: image ?? this.image,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (image != null) {
      result.addAll({'image': image});
    }
    if (name != null) {
      result.addAll({'name': name});
    }

    return result;
  }

  String toJson() => json.encode(toMap());

  @override
  String toString() => 'CategoryList(image: $image, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TopicsListData &&
        other.image == image &&
        other.name == name;
  }

  @override
  int get hashCode => image.hashCode ^ name.hashCode;
}
