import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PaymentMethodListShimmer extends StatelessWidget {
  const PaymentMethodListShimmer({super.key, this.itemCount = 2});
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.18),
      highlightColor: Colors.white.withValues(alpha: 0.45),
      period: const Duration(milliseconds: 1200),
      child: ListView.separated(
        padding: const EdgeInsets.only(bottom: 15),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, __) => const _SkeletonRow(),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Line(width: 30, height: 15),
            SizedBox(width: 8),
          Expanded(
            child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Line(width: 110, height: 15, alpha: 0.6),
                SizedBox(height: 5),
                _Line(width: 180, height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.width,
    required this.height,
    this.alpha = 0.9,
  });

  final double width;
  final double height;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: alpha),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
