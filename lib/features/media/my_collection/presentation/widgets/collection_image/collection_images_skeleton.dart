import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CollectionImagesSkeleton extends StatelessWidget {
  const CollectionImagesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
       gradient: LinearGradient(
          colors: [
            AppThemeColors.skeltonShimmerBgColor(context),
            AppThemeColors.skeltonShimmerShinningColor(context),
            AppThemeColors.skeltonShimmerBgColor(context),
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDatePlaceholder(context),
      
          const SizedBox(height: AppSpacing.sm),
      
          _buildGrid(context),
      
          const SizedBox(height: AppSpacing.lg),
      
          _buildDatePlaceholder(context),
      
          const SizedBox(height: AppSpacing.sm),
      
          _buildGrid(context),
        ],
      ),
    );
  }

  Widget _buildDatePlaceholder(BuildContext context) {
    return Container(
      width: 85,
      height: 18,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 9,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: AppSpacing.xs,
        mainAxisSpacing: AppSpacing.xs,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        );
      },
    );
  }
}
