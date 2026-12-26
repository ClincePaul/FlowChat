import 'dart:io';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/core/utils/formatters/file_size_formatter.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/blink/blink_any_widget.dart';

class AudioPreviewFileInfo extends StatelessWidget {
  final String filePath;
  final String date;
  final bool isAudioEdited;
  final Color iconColor;

  const AudioPreviewFileInfo({
    super.key,
    required this.filePath,
    required this.date,
    required this.isAudioEdited,
    required this.iconColor,
  });

  Future<int> _getFileSize(String filePath) async {
    final file = File(filePath);

    if (!await file.exists()) return 0;

    return file.length();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.xxs,
        top: AppSpacing.smPlus,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.data_usage_rounded,
                size: AppIconSize.iconxxs,
                color: iconColor,
              ),
              const SizedBox(width: AppSpacing.xxs),

              FutureBuilder<int>(
                key: ValueKey(filePath),
                future: _getFileSize(filePath),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SizedBox(width: 30, height: 10);
                  }

                  if (snapshot.hasError || !snapshot.hasData) {
                    return const SizedBox.shrink();
                  }

                  return Text(
                    FileSizeFormatter.format(snapshot.data!),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: 10,
                    ),
                  );
                },
              ),

              const SizedBox(width: AppSpacing.md),

              Icon(
                Icons.access_time_rounded,
                size: AppIconSize.iconxxs,
                color: iconColor,
              ),
              const SizedBox(width: AppSpacing.xxs),

              Text(
                date,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                  fontSize: 10,
                ),
              ),

              if (isAudioEdited) ...[
                const Spacer(),
                const BlinkingWidget(
                  child: Icon(
                    Icons.task_alt,
                    size: AppIconSize.iconSm,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: AppSpacing.xxs),
                BlinkingWidget(
                  child: Text(
                    tr(context, 'edited'),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: 11.5,
                      color: Colors.green,
                    ),
                  ),
                ),
              ],
            ],
          ),

          if (isAudioEdited) ...[
            const SizedBox(height: AppSpacing.s),
            Text(
              tr(context, 'edited_audio_warning'),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.normal,
                fontSize: 11.5,
                color: AppColors.warning,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }
}
