// lib/widgets/post_shimmer_loader.dart

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PostShimmerLoader extends StatelessWidget {
  final int itemCount;
  const PostShimmerLoader({super.key, this.itemCount = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (_, __) => _ShimmerCard(),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Row(children: [
              _box(38, 38, radius: 19),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _box(120, 11),
                const SizedBox(height: 5),
                _box(80, 9),
              ]),
              const Spacer(),
              _box(20, 20, radius: 4),
            ]),
          ),
          // Image
          _box(double.infinity, 380, radius: 0),
          // Actions
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
            child: Row(children: [
              _box(28, 28, radius: 4),
              const SizedBox(width: 14),
              _box(28, 28, radius: 4),
              const SizedBox(width: 14),
              _box(28, 28, radius: 4),
              const Spacer(),
              _box(28, 28, radius: 4),
            ]),
          ),
          Padding(padding: const EdgeInsets.fromLTRB(14, 4, 14, 4), child: _box(100, 11)),
          Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 4), child: _box(double.infinity, 11)),
          Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 14), child: _box(200, 11)),
          const Divider(height: 1, thickness: 0.5),
        ],
      ),
    );
  }

  Widget _box(double w, double h, {double radius = 4}) => Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      );
}
