import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/core/theme/app_theme_colors.dart';

/// Pulsing skeleton placeholders displayed while notices are loading.
class NoticeSkeleton extends StatefulWidget {
  const NoticeSkeleton({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeleton> createState() => _NoticeSkeletonState();
}

class _NoticeSkeletonState extends State<NoticeSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppThemeColors.of(context);
    final baseColor = colors.surfaceMuted;
    final cardColor = colors.surface;
    final borderColor = colors.border;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final shimmerOpacity = 0.45 + (_controller.value * 0.45);
        return ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.md),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, index) {
            return Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(color: borderColor),
              ),
              child: Opacity(
                opacity: shimmerOpacity,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: baseColor,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSm,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 14,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: baseColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Container(
                            height: 14,
                            width: 180,
                            decoration: BoxDecoration(
                              color: baseColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Container(
                            height: 10,
                            width: 110,
                            decoration: BoxDecoration(
                              color: baseColor,
                              borderRadius: BorderRadius.circular(4),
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
        );
      },
    );
  }
}
