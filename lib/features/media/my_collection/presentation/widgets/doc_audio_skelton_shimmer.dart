import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CollectionDocumentsSkeleton extends StatelessWidget {
  const CollectionDocumentsSkeleton({super.key});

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

          const SizedBox(
            height: AppSpacing.sm,
          ),

          _buildDocumentList(context, 5),

          const SizedBox(
            height: AppSpacing.lg,
          ),

          _buildDatePlaceholder(context),

          const SizedBox(
            height: AppSpacing.sm,
          ),

          _buildDocumentList(context, 4),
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

  Widget _buildDocumentList(
    BuildContext context,
    int itemCount,
  ) {
    return Column(
      children: List.generate(
        itemCount,
        (index) => Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.sm,
          ),
          child: _buildDocumentPlaceholder(context),
        ),
      ),
    );
  }

  Widget _buildDocumentPlaceholder(BuildContext context) {
    return Row(
      children: [
        // File type placeholder.
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ),

        const SizedBox(
          width: AppSpacing.smPlus,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Document name.
              Container(
                height: 18,
                width: double.infinity,
                decoration: BoxDecoration(
                  color:
                      Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppRadius.xsPlus),
                ),
              ),

              const SizedBox(
                height: AppSpacing.s,
              ),

              // Size + divider + time.
              Row(
                children: [
                  Container(
                    height: 11,
                    width: 55,
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(AppRadius.xs),
                    ),
                  ),

                  const SizedBox(
                    width: AppSpacing.sm,
                  ),

                  Container(
                    width: 1,
                    height: 13,
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                  ),

                  const SizedBox(
                    width: AppSpacing.sm,
                  ),

                  Container(
                    height: 11,
                    width: 85,
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(AppRadius.xs),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
