import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AppWarningDialog extends StatelessWidget {
  final String title;
  final String message;
  final String acceptText;
  final String declineText;

  final VoidCallback? onAccept;
  final VoidCallback? onDecline;

  final Color? onAcceptTextColor;
  final Color? onDiscardTextColor;
  final double? onacceptTextFontsize;

  const AppWarningDialog({
    super.key,
    required this.title,
    required this.message,
    this.acceptText = "Accept",
    this.declineText = "Discard",
    this.onAccept,
    this.onDecline,
    this.onAcceptTextColor,
    this.onDiscardTextColor,
    this.onacceptTextFontsize,
  });

  /// Shows the dialog with the default animation.
  static Future<void> show({
    required BuildContext context,
    required String title,
    required String message,
    String? acceptText,
    String? declineText,
    VoidCallback? onAccept,
    VoidCallback? onDecline,
    Color? onAcceptTextColor,
    Color? onDiscardTextColor,
    double? onacceptTextFontsize,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Warning Dialog',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return AppWarningDialog(
          title: title,
          message: message,
          acceptText: acceptText ?? tr(context, 'accept'),
          declineText:declineText ??  tr(context, 'decline'),
          onAccept: onAccept,
          onDecline: onDecline,
          onAcceptTextColor: onAcceptTextColor,
          onDiscardTextColor: onDiscardTextColor,
          onacceptTextFontsize: onacceptTextFontsize,
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        return FadeTransition(
          opacity: curvedAnimation,
          child: ScaleTransition(
            scale: Tween<double>(
              begin: 0.90,
              end: 1.0,
            ).animate(curvedAnimation),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          color: AppThemeColors.appWarningDialogueBgColor(context),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.smPlus),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 45,
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(AppRadius.xl),
                      ),
                      onTap: () {
                        Navigator.pop(context, false);
                        onDecline?.call();
                      },
                      child: Center(
                        child: Text(
                          declineText,
                          style: Theme.of(context).textTheme.headlineMedium!
                              .copyWith(
                                fontWeight: FontWeight.normal,
                                color: onDiscardTextColor ?? AppColors.close,
                                fontSize: 14,
                              ),
                        ),
                      ),
                    ),
                  ),

                  Container(
                    width: 1,
                    height: 28,
                    color: AppThemeColors.appWarningDialogueDividerColor(
                      context,
                    ),
                  ),

                  Expanded(
                    child: InkWell(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(AppRadius.lg),
                      ),
                      onTap: () async {
                        Navigator.pop(context, true);
                        onAccept?.call();
                      },
                      child: Center(
                        child: Text(
                          acceptText,
                          style: Theme.of(context).textTheme.headlineMedium!
                              .copyWith(
                                fontWeight: FontWeight.w500,
                                color: onAcceptTextColor ?? AppColors.save,
                                fontSize: onacceptTextFontsize ?? 15,
                              ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
