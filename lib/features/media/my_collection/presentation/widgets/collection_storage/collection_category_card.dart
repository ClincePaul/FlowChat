import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class CollectionCategory {
  final String title;
  final int count;
  final IconData icon;
  final Color iconColor;

  const CollectionCategory({
    required this.title,
    required this.count,
    required this.icon,
    required this.iconColor,
  });
}

class CollectionCategoryCard extends StatelessWidget {
  final CollectionCategory category;
  final double width;
  final Color bgColor;

  const CollectionCategoryCard({
    super.key,
    required this.category,
    required this.width,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.smPlus),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: AppSpacing.s),
            SizedBox(
              height: 32,
              width: 35,
              child: shapeButton(
                context,
                category.icon,
                isSelected: false,
                onTap: () {},
                iconPadding: AppSpacing.s,
                buttonColorValue:category.iconColor.withValues(alpha: 0.07),
                iconColorValue:category.iconColor,
                size: AppIconSize.iconLg
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            Text(
              category.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
            ),

            const SizedBox(height: AppSpacing.xs),

            Text(
              '${category.count}',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
