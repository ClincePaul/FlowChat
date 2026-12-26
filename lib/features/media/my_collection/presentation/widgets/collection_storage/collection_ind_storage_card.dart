import 'package:flowchat/core/storage/app_storage_limits.dart';
import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/core/storage/app_storage_stats.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/utils/storage_size_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_card.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_content.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_title.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class CollectionIndStorageCard extends StatefulWidget {
  final AppStorageService storageService;
  final Color bgColor;
  final ValueChanged<int> onCategoryTap;
  const CollectionIndStorageCard({
    super.key,
    required this.storageService,
    required this.bgColor,
    required this.onCategoryTap,
  });

  @override
  State<CollectionIndStorageCard> createState() =>
      _CollectionIndStorageCardState();
}

class _CollectionIndStorageCardState extends State<CollectionIndStorageCard> {
  AppStorageStats? storageStats;

  @override
  void initState() {
    super.initState();
    _loadStorageStats();
  }

  Future<void> _loadStorageStats() async {
    final stats = await widget.storageService.getStorageStats();

    if (!mounted) return;

    setState(() {
      storageStats = stats;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionTitle(context, tr(context, 'storage_details')),

        const SizedBox(height: AppSpacing.s),

        buildDetailsCard(
          context,
          buttonColorValue: widget.bgColor,
          children: [
            const SizedBox(height: AppSpacing.xs),
            InkWell(
              onTap: () => widget.onCategoryTap(1),
              child: sectionContent(
                context,
                icon: Icons.image_outlined,
                title: tr(context, 'images'),
                value: storageStats == null
                    ? '0 / 0'
                    : '${StorageSizeUtils.formatBytes(storageStats!.imagesSize)} / '
                          '${StorageSizeUtils.formatBytes(AppStorageLimits.getLimit(AppStorageType.images))}',
                iconColor: AppColors.gallery,
                iconBgColor: AppColors.gallery.withValues(alpha: 0.07),
                 valueFontSize: 12.5,
                valueFontWeight: FontWeight.w400,
                verticalgap: AppSpacing.mdPlus,
                onActionButtonClicked: () {},
                titleTextStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal,fontSize: 11.7),
              ),
            ),

            buildDivider(context),

            InkWell(
               onTap: () => widget.onCategoryTap(2),
              child: sectionContent(
                context,
                icon: Icons.description_outlined,
                title: tr(context, 'documents'),
                value: storageStats == null
                    ? '0 / 0'
                    : '${StorageSizeUtils.formatBytes(storageStats!.documentsSize)} / '
                          '${StorageSizeUtils.formatBytes(AppStorageLimits.getLimit(AppStorageType.documents))}',
                iconColor: AppColors.document,
                iconBgColor: AppColors.document.withValues(alpha: 0.07),
                onActionButtonClicked: () {},
                 valueFontSize: 12.5,
                valueFontWeight: FontWeight.w400,
                verticalgap: AppSpacing.mdPlus,
                titleTextStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400,fontSize: 11.7),
              ),
            ),

            buildDivider(context),

            InkWell(
            onTap: () => widget.onCategoryTap(3),
              child: sectionContent(
                context,
                icon: Icons.message_outlined,
                title: tr(context, 'messages'),
                value: '0/0',
                iconColor: AppColors.poll,
                iconBgColor: AppColors.poll.withValues(alpha: 0.07),
                onActionButtonClicked: () {},
                  valueFontSize: 12.5,
                valueFontWeight: FontWeight.w400,
                verticalgap: AppSpacing.mdPlus,
                 titleTextStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal,fontSize: 11.7),
              ),
            ),

            buildDivider(context),

            InkWell(
              onTap: () => widget.onCategoryTap(4),
              child: sectionContent(
                context,
                icon: Icons.audio_file_outlined,
                title: tr(context, 'audio'),
                value: storageStats == null
                    ? '0 / 0'
                    : '${StorageSizeUtils.formatBytes(storageStats!.audioSize)} / '
                          '${StorageSizeUtils.formatBytes(AppStorageLimits.getLimit(AppStorageType.audio))}',
                iconColor: AppColors.audio,
                iconBgColor: AppColors.audio.withValues(alpha: 0.07),
                onActionButtonClicked: () {},
                valueFontSize: 12.5,
                valueFontWeight: FontWeight.w400,
                verticalgap: AppSpacing.mdPlus,
                 titleTextStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal,fontSize: 11.7),
              ),
            ),

            buildDivider(context),

            InkWell(
              onTap: () => widget.onCategoryTap(5),
              child: sectionContent(
                context,
                icon: Icons.video_library_outlined,
                title: tr(context, 'videos'),
                value: storageStats == null
                    ? '0 / 0'
                    : '${StorageSizeUtils.formatBytes(storageStats!.videosSize)} / '
                          '${StorageSizeUtils.formatBytes(AppStorageLimits.getLimit(AppStorageType.videos))}',
                iconColor: AppColors.video,
                iconBgColor: AppColors.video.withValues(alpha: 0.07),
                onActionButtonClicked: () {},
                verticalgap: AppSpacing.mdPlus,
                valueFontSize: 12.5,
                valueFontWeight: FontWeight.w400,
                 titleTextStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal,fontSize: 11.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildDivider(BuildContext context) {
    return Divider(
      height: 0.5,
      indent: 43,
      thickness: 0.8,
      color: AppThemeColors.appWarningDialogueDividerColor(context),
    );
  }
}
