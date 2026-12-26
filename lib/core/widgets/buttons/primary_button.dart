import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/state/theme/ui_theme_provider.dart';
import 'package:flowchat/theme/base/app_button_size.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

class PrimaryButton extends ConsumerWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double height;
  final IconData? icon;
  final double? iconSize;
  final TextStyle? textStyle;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? iconColor;
  final double? iconTextGap;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.height = AppButtonSize.buttonHeight,
    this.icon,
    this.iconSize,
    this.textStyle,
    this.borderRadius,
    this.backgroundColor,
    this.iconColor,
    this.iconTextGap,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final btnColor = backgroundColor ?? ref.watch(uiThemeProvider);
    final isDisabled = onPressed == null || isLoading;
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style:
            ElevatedButton.styleFrom(
              backgroundColor: btnColor,
              disabledBackgroundColor: isLoading
                  ? btnColor
                  : btnColor?.withValues(alpha: 0.5),
              foregroundColor: Colors.white,
              disabledForegroundColor: Colors.white.withValues(alpha: 0.4),
              elevation: 0,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              padding: EdgeInsets.zero,
              splashFactory: NoSplash.splashFactory,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? AppRadius.xl,
                ),
                side: borderColor != null
                    ? BorderSide(color: borderColor!, width: 1)
                    : BorderSide.none,
              ),
            ).copyWith(
              mouseCursor: WidgetStateProperty.all(SystemMouseCursors.click),
            ),

        child: isLoading
            ? SizedBox(
                height: AppSpacing.lg,
                width: AppSpacing.lg,
                child: Lottie.asset(AppAssets.loading, height: 30),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: iconSize ?? AppIconSize.iconLg,
                      color: iconColor,
                    ),
                    SizedBox(width: iconTextGap ?? AppSpacing.xxs),
                  ],

                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                      softWrap: false,
                      style:
                          textStyle ??
                          Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: isDisabled
                                ? Colors.white.withValues(alpha: 0.6)
                                : Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 14.5
                          ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
