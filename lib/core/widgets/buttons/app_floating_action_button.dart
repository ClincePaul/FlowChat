import 'package:flowchat/core/state/theme/ui_theme_provider.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppFloatingActionButton extends ConsumerWidget {
  final VoidCallback? onTap;
  final IconData icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? width;
  final double? height;
  final double? iconSize;
  final Object heroTag;
  final double? elevation;

  const AppFloatingActionButton({
    super.key,
    required this.onTap,
    required this.icon,
    required this.heroTag,
    this.backgroundColor,
    this.iconColor,
    this.width,
    this.height,
    this.iconSize,
    this.elevation,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: width ?? 45,
      height: height ?? 45,
      child: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
        heroTag: heroTag,
        backgroundColor: backgroundColor ?? ref.watch(uiThemeProvider),
        elevation: elevation ?? 3,
        onPressed: onTap,
        child: Icon(
          icon,
          size: iconSize ?? 24,
          color: iconColor ?? Colors.white,
        ),
      ),
    );
  }
}
