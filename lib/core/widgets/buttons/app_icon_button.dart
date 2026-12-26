import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color? color;
  final double? containerSize;

  final Color? backgroundColor;
  final Color? borderColor;
  final double borderWidth;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry padding;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 24,
    this.color,
    this.containerSize,

    this.backgroundColor,
    this.borderColor,
    this.borderWidth = 0,
    this.borderRadius,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final boxSize = containerSize ?? 48; // default = good UX

    final hasDecoration =
        backgroundColor != null ||
        borderColor != null ||
        borderWidth > 0 ||
        borderRadius != null;

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      onTap: onTap,
      mouseCursor: SystemMouseCursors.click,
      child: Container(
        width: boxSize,
        height: boxSize,
        padding: padding,
        decoration: hasDecoration
            ? BoxDecoration(
                color: backgroundColor,
                border: borderColor != null
                    ? Border.all(color: borderColor!, width: borderWidth)
                    : null,
                borderRadius: borderRadius,
              )
            : null,
        child: Center(
          // 🔥 keeps icon centered even when size shrinks
          child: Icon(
            icon,
            size: size,
            color: color ?? Theme.of(context).iconTheme.color,
          ),
        ),
      ),
    );
  }
}
