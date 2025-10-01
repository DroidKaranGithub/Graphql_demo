import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Shimmer for the "Manage Subscriptions" screen.
/// Swap this in while you fetch the subscriptions.
class ManageSubscriptionsShimmer extends StatelessWidget {
  const ManageSubscriptionsShimmer({super.key, this.itemCount = 3});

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
        itemCount: 10, // +1 for the title bar
        separatorBuilder: (_, __) => const SizedBox(height: 6),
        itemBuilder: (context, index) {
          return const _SubscriptionSkeletonCard();
        },
      ),
    );
  }
}

class _SubscriptionSkeletonCard extends StatelessWidget {
  const _SubscriptionSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
      ),
     padding: const EdgeInsets.all(15),
      child: const Row(
        children: [
          // avatar
          _Circle(w: 64, h: 64),
          SizedBox(width: 14),
          // name + handle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Bar(w: 150, h: 18), // name
                SizedBox(height: 8),
                _Bar(w: 150, h: 14), // @handle
              ],
            ),
          ),
          SizedBox(width: 14),
          // trailing price + chevron
          Row(
            children: [
              _Pill(w: 40, h: 22), // $x.xx/mo
              SizedBox(width: 5),
              _Circle(w: 18, h: 18), // chevron hint
            ],
          ),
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
        color: Colors.white,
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
      decoration: const BoxDecoration(
        color: Colors.white,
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(h / 2),
      ),
    );
  }
}
