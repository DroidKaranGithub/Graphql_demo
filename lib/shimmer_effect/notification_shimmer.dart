import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Use where you currently show the CircularProgressIndicator:
/// vm.isLoading ? const NotificationListShimmer() : your ListView
class NotificationListShimmer extends StatelessWidget {
  const NotificationListShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final base = Colors.white.withValues(alpha: 0.18);
    final highlight = Colors.white.withValues(alpha: 0.45);

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      period: const Duration(milliseconds: 1200),
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        itemCount: itemCount + 2, // header chip + list + section chip
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          // index 0 -> title "Notifications" is already in the app bar
          // if (index == 0) return const _SectionChip(width: 70); // "Today"
          // if (index == itemCount + 1) {
          //   return const Padding(
          //     padding: EdgeInsets.only(top: 6),
          //     child: _SectionChip(width: 100), // "This Week"
          //   );
          // }
          return const _NotificationSkeletonTile();
        },
      ),
    );
  }
}

/// The purple card with avatar/icon, two lines of text and a trailing time chip.
class _NotificationSkeletonTile extends StatelessWidget {
  const _NotificationSkeletonTile();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Circle(w: 25, h: 25), // icon/avatar placeholder
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2),
                _Bar(w: double.infinity, h: 14), // title
                SizedBox(height: 8),
                _Bar(w: 220, h: 12), // message line 1
                SizedBox(height: 6),
                _Bar(w: 160, h: 12), // message line 2
              ],
            ),
          ),
          SizedBox(width: 10),
          _Pill(w: 34, h: 20), // trailing time chip
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.w, required this.h});
  final double w;
  final double h;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.w, required this.h});
  final double w;
  final double h;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.w, required this.h});
  final double w;
  final double h;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(h / 2),
      ),
    );
  }
}

// class _SectionChip extends StatelessWidget {
//   const _SectionChip({required this.width});
//   final double width;

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Container(
//         width: width,
//         height: 20,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//     );
//   }
// }
