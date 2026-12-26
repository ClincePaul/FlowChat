import 'dart:io';

import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/document_utils/document_opener_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget docEmptyState(BuildContext context, String? filepath) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const EmptyState(
        errorimage: AppAssets.errorState,
        title: "Unsupported File Format",
        description: "Try opening it with an external app.",
        titleFontSize: 13.5,
      ),
      const SizedBox(height: AppSpacing.mdPlus),
      GestureDetector(
        onTap: () async {
          if (filepath == null) return;
          final opened = await DocumentOpenerUtils.open(File(filepath));

          if (!opened && context.mounted) {
            AppSoundService.play(AppSound.notification);
            AppStatusBanner.show(
              context: context,
              message: tr(context, "unable_to_open_document"),
              icon: Icons.account_circle_outlined,
              position: AppStatusBannerPosition.top,
            );
          }
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.open_in_new, size: 16, color: AppColors.linkColor),
            const SizedBox(width: 5),
            Text(
              tr(context, 'openwith'),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w500,
                color: AppColors.linkColor,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
