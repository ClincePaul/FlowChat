import 'package:flutter/material.dart';

enum AppOverlayPosition { top, bottom }

class AppBottomOverlay extends StatelessWidget {
  final Widget child;
  final double horizontalMargin;
  final double verticalMargin;
  final double? maxWidth;
  final double borderRadius;
  final AppOverlayPosition position;

  const AppBottomOverlay({
    super.key,
    required this.child,
    this.horizontalMargin = 6,
    this.verticalMargin = 12,
    this.maxWidth,
    this.borderRadius = 20,
    this.position = AppOverlayPosition.bottom,
  });
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    double horizontalMargin = 8,
    double verticalMargin = 12,
    double? maxWidth,
    double borderRadius = 20,
    AppOverlayPosition position = AppOverlayPosition.bottom,
    bool barrierDismissible = true,
    Color barrierColor = Colors.black54,
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: false,
      barrierLabel: 'Overlay',
      barrierColor: barrierColor,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return AppBottomOverlay(
          horizontalMargin: horizontalMargin,
          verticalMargin: verticalMargin,
          maxWidth: maxWidth,
          borderRadius: borderRadius,
          position: position,
          child: child,
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        final Offset beginOffset;

        switch (position) {
          case AppOverlayPosition.bottom:
            // Bottom → Top
            beginOffset = const Offset(0, 1);
            break;

          case AppOverlayPosition.top:
            // Top → Bottom
            beginOffset = const Offset(0, -1);
            break;
        }

        return SlideTransition(
          position: Tween<Offset>(
            begin: beginOffset,
            end: Offset.zero,
          ).animate(curvedAnimation),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          // Outside tap area
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Navigator.of(context).pop();
              },
              child: const SizedBox.expand(),
            ),
          ),

          // Floating overlay
          Positioned(
            left: horizontalMargin,
            right: horizontalMargin,
            top: position == AppOverlayPosition.top ? verticalMargin : null,
            bottom: position == AppOverlayPosition.bottom
                ? verticalMargin
                : null,
            child: Align(
              alignment: Alignment.center,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth ?? 400),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
