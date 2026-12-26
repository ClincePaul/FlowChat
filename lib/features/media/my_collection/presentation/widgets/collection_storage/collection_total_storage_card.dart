import 'package:flowchat/core/storage/app_storage_limits.dart';
import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/core/utils/storage_size_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class CollectionStorageCard extends StatefulWidget {
  final AppStorageService storageService;
  final Color bgColor;

  const CollectionStorageCard({super.key, required this.storageService, required this.bgColor});

  @override
  State<CollectionStorageCard> createState() => _CollectionStorageCardState();
}

class _CollectionStorageCardState extends State<CollectionStorageCard> {
  int currentStorageBytes = 0;
  bool isLoading = true;

  int get maxStorageBytes {
  return AppStorageLimits.limits.values.fold(
    0,
    (total, limit) => total + limit,
  );
}

  @override
  void initState() {
    super.initState();
    _loadStorageDetails();
  }

  Future<void> _loadStorageDetails() async {
    try {
      final stats = await widget.storageService.getStorageStats();

      if (!mounted) return;

      setState(() {
        currentStorageBytes = stats.totalSize;
        isLoading = false;
      });
    } catch (e) {
     
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = widget.bgColor;

  final actualProgress = maxStorageBytes <= 0
    ? 0.0
    : (currentStorageBytes / maxStorageBytes).clamp(0.0, 1.0);

final progress = currentStorageBytes > 0
    ? actualProgress.clamp(0.02, 1.0)
    : 0.0;

    return Container(
      height: 115,
      width: double.infinity,
      padding: const EdgeInsets.only(left: AppSpacing.md , top: AppSpacing.md , right:AppSpacing.md , bottom:AppSpacing.mdPlus ),
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.circular(AppRadius.smPlus),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr(context,'all_files'),
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
          ),

          const Spacer(),

          if (isLoading)...[
             Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '0',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
                Text(
                  ' / 0',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s),
            const SizedBox(
              height: 6,
              child: LinearProgressIndicator(minHeight: 6 , color: AppColors.selection,),
            )
          ]
          else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  StorageSizeUtils.formatBytes(currentStorageBytes),
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
                Text(
                  ' / ${StorageSizeUtils.formatBytes(maxStorageBytes)}',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.s),

            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.smPlus),
              child: LinearProgressIndicator(
                value:progress,
                minHeight: 8,
                backgroundColor: Colors.grey.withValues(alpha: 0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            ),
           
          ],
        ],
      ),
    );
  }
}
