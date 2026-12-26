import 'dart:ui';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

import 'app_status_banner.dart';

class AppStatusBannerWidget extends StatefulWidget {
  final double screenHeight;
  final String message;
  final IconData icon;
  final AppStatusBannerPosition position;
  final String? actionButtonNmae;
  final VoidCallback? onActionButtonClicked;

  const AppStatusBannerWidget({
    super.key,
    required this.screenHeight,
    required this.message,
    required this.icon,
    required this.position,
    this.actionButtonNmae,
    this.onActionButtonClicked,
  });

  @override
  State<AppStatusBannerWidget> createState() => _AppStatusBannerWidgetState();
}

class _AppStatusBannerWidgetState extends State<AppStatusBannerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: AppMotion.mediumLow,
    );

    fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: AppMotion.enter,
      ),
    );

    slideAnimation = Tween<Offset>(
      begin: widget.position == AppStatusBannerPosition.top
          ? const Offset(0, -0.4)
          : const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: AppMotion.decelerate,
      ),
    );

    scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: AppMotion.enter,
      ),
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.position == AppStatusBannerPosition.top
          ? widget.screenHeight * 0.05
          : null,
      bottom: widget.position == AppStatusBannerPosition.down
          ? widget.screenHeight * 0.05
          : null,
      left: 20,
      right: 20,
      child: Material(
        color: Colors.transparent,
        child: SlideTransition(
          position: slideAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: ScaleTransition(
              scale: scaleAnimation,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.xs),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 8,
                    sigmaY: 8,
                  ),
                  child: Container(
                    padding: AppPadding.statusBannerPadding,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.xs),
                      color: AppThemeColors.appStatusBannerBgColor(context),
                      border: Border.all(
                        color: AppThemeColors
                            .appStatusBannerBorderColor(context),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          widget.icon,
                          size: AppIconSize.iconMd,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                           widget.message,
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.normal),
                          ),
                        ),
                     if(widget.actionButtonNmae?.isNotEmpty == true)
                        GestureDetector(
                          onTap: widget.onActionButtonClicked,
                          child: Text(
                              widget.actionButtonNmae!,
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.normal,color: Colors.blue),
                            ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

