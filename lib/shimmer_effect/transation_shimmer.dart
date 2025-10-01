
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Show while the transactions API is loading
class TransactionsShimmer extends StatelessWidget {
  const TransactionsShimmer({super.key, this.itemCount = 6});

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
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        itemCount: itemCount + 1, // +1 header "Transactions"
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return const _HeaderBar(); // "Transactions"
          }
          return const _TransactionCardSkeleton();
        },
      ),
    );
  }
}

/// ---------- Pieces ----------

class _HeaderBar extends StatelessWidget {
  const _HeaderBar();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: 120,
        height: 20,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class _TransactionCardSkeleton extends StatelessWidget {
  const _TransactionCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
       color: Colors.white.withValues(alpha: 0.18),
 
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // small rounded square brand icon
          const _RoundedSquare(w: 28, h: 28, radius: 6),
          const SizedBox(width: 12),

          // middle: date + masked card text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _Bar(w: 160, h: 14), // date: "December 16, 2024"
                SizedBox(height: 8),
                _Bar(w: 120, h: 12), // "**** **** **** 0123"
              ],
            ),
          ),

          const SizedBox(width: 12),

          // trailing: amount and maybe a tiny chevron
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              _Pill(w: 60, h: 20), // "+$2.99"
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

class _RoundedSquare extends StatelessWidget {
  const _RoundedSquare({required this.w, required this.h, this.radius = 8});
  final double w;
  final double h;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
