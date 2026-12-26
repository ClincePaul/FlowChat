import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/tutorials/tutorial_model.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class TutorialCard extends StatelessWidget {
  final TutorialModel item;

  const TutorialCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Image.asset(
              AppAssets.editingTutorial,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 160,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            item.title,
            style: theme.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          Text(
            item.shortDesc,
            style: theme.textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          Text(
            item.longDesc,
            style: theme.textTheme.bodySmall!.copyWith(
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
