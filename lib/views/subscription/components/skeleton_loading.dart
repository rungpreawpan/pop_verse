import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../constant/app_colors.dart';

class SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const SkeletonBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}

class PackageCardSkeleton extends StatelessWidget {
  const PackageCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceVariant,
      highlightColor: AppColors.cardHighlight,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SkeletonBox(width: 100.0, height: 22.0, borderRadius: 6),
                SkeletonBox(width: 70.0, height: 26.0, borderRadius: 20),
              ],
            ),
            const SizedBox(height: 12.0),
            const SkeletonBox(width: 160.0, height: 14.0),
            const SizedBox(height: 20.0),
            const SkeletonBox(width: 120.0, height: 36.0, borderRadius: 6),
            const SizedBox(height: 24.0),
            const SkeletonBox(width: double.infinity, height: 1.0),
            const SizedBox(height: 16.0),
            ...List.generate(
              3,
              (i) => Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  children: [
                    const SkeletonBox(width: 20.0, height: 20.0, borderRadius: 10),
                    const SizedBox(width: 10.0),
                    SkeletonBox(width: 80.0 + (i * 20), height: 14.0),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            const SkeletonBox(width: double.infinity, height: 52.0, borderRadius: 14),
          ],
        ),
      ),
    );
  }
}

class HistoryCardSkeleton extends StatelessWidget {
  const HistoryCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceVariant,
      highlightColor: AppColors.cardHighlight,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SkeletonBox(width: 120.0, height: 18.0),
                SkeletonBox(width: 60.0, height: 24.0, borderRadius: 12),
              ],
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SkeletonBox(width: 80.0, height: 12.0),
                      SizedBox(height: 6.0),
                      SkeletonBox(width: 100.0, height: 14.0),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SkeletonBox(width: 80.0, height: 12.0),
                      SizedBox(height: 6.0),
                      SkeletonBox(width: 100.0, height: 14.0),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            const SkeletonBox(width: 140.0, height: 12.0),
          ],
        ),
      ),
    );
  }
}

class PackageSkeletonList extends StatelessWidget {
  final int count;
  const PackageSkeletonList({super.key, this.count = 3});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(count, (_) => const PackageCardSkeleton()),
    );
  }
}

class HistorySkeletonList extends StatelessWidget {
  final int count;
  const HistorySkeletonList({super.key, this.count = 4});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(count, (_) => const HistoryCardSkeleton()),
    );
  }
}
