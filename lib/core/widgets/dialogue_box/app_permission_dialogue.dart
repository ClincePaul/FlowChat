import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/core/services/audio/audio_recorder_service.dart';

class OpenSettingsDialog extends StatelessWidget {
  final IconData permissionIcon;
  final String title;
  final String message;
  final Color colorShade;
  const OpenSettingsDialog({
    super.key,
    required this.permissionIcon,
    required this.title,
    required this.message,
    required this.colorShade,
  });

  static Future<void> show(
    BuildContext context, {
    required IconData permissionIcon,
    required String title,
    required String message,
    required Color colorShade,
  }) {
    return showDialog(
      context: context,
      builder: (_) => OpenSettingsDialog(
        permissionIcon: permissionIcon,
        title: title,
        message: message,
        colorShade: colorShade,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: AppThemeColors.appWarningDialogueBgColor(context),
          borderRadius: BorderRadius.circular(AppRadius.xsPlus),
        ),
        child: Stack(
          children: [
            Padding(
              padding: AppPadding.screenPadding,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: AppSpacing.xl + AppSpacing.xs),

                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colorShade.withValues(alpha: 0.5),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      permissionIcon,
                      size: AppIconSize.iconHugexl,
                      color: colorShade,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  Text(
                    title,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineMedium!.copyWith(fontSize: 15.5),
                  ),

                  const SizedBox(height: AppSpacing.s),

                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.normal,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          overlayColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          shadowColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          surfaceTintColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          splashFactory: NoSplash.splashFactory,
                        ),

                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          tr(context, 'cancel'),
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(fontWeight: FontWeight.normal),
                        ),
                      ),

                      TextButton(
                        style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          overlayColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          shadowColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          surfaceTintColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          splashFactory: NoSplash.splashFactory,
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          AudioRecordingService.openSettings();
                        },
                        child: Text(
                          tr(context, 'open_settings'),
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(color: colorShade),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Positioned(
              top: 93,
              left: 160,
              child: Container(
                padding: AppPadding.xs,
                decoration: BoxDecoration(
                  color: colorShade.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.settings,
                  size: AppIconSize.iconLg,
                  color: Colors.white,
                ),
              ),
            ),

            Positioned(
              top: -25,
              left: -23,
              child: Icon(
                Icons.settings,
                size: 65,
                color: colorShade.withValues(alpha: 0.25),
              ),
            ),

            Positioned(
              top: 24,
              left: -16,
              child: Transform.rotate(
                angle: -0.75, // rotate slightly to the left
                child: Icon(
                  Icons.settings,
                  size: 65,
                  color: colorShade.withValues(alpha: 0.15),
                ),
              ),
            ),

            Positioned(
              top: -14,
              left: 24,
              child: Icon(
                Icons.settings,
                size: 65,
                color: colorShade.withValues(alpha: 0.15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
