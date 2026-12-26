import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class BottomWarningDialogue extends StatelessWidget {
  final String? title;
  final String messageOne;
  final String? messageTwo;
  const BottomWarningDialogue({
    super.key,
    this.title,
    required this.messageOne,
    required this.messageTwo,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: AppThemeColors.appBottomSheetBgColor(context),
      borderRadius: BorderRadius.circular(AppRadius.sm),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.sm,
          top: AppSpacing.md,
          bottom: AppSpacing.mdPlus,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              title ?? tr(context, 'file_converter_warning_title'),
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 13.5,
              ),
            ),
    
            const SizedBox(height: AppSpacing.md),
    
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: Container(
                    height: 118,
                    width: 95,
                    color: const Color(0xFFEAF5FB),
                    child: Image.asset(
                      AppAssets.note,
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.center,
                    ),
                  ),
                ),
    
                const SizedBox(width: AppSpacing.sm),
    
                // Message + buttons
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        messageOne,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          height: 1.4,
                        ),
                      ),
    
                      const SizedBox(height: AppSpacing.sm),
    
                      Text(
                        messageTwo ?? '',
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.4,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
    
                      const SizedBox(height: AppSpacing.md),
    
                      Align(
                        alignment: Alignment.bottomRight,
                        child: SizedBox(
                          width: 110,
                          child: PrimaryButton(
                            text: tr(context, 'got_it'),
                            onPressed: () {
                              Navigator.of(context).pop(false);
                            },
    
                            height: 32,
                            textStyle: theme.textTheme.bodySmall?.copyWith(
                          height: 1.4,
                          fontSize: 13,
                          color: Colors.white
                        ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
