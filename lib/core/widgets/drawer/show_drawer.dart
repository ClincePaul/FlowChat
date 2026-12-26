import 'package:flowchat/core/models/menu/app_menu_items.dart';
import 'package:flowchat/core/widgets/drawer/drawer.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flutter/material.dart';

Future<String?> showDrawer({
  required BuildContext context,
  required List<AppMenuItem> items,
  required DrawerPosition position,
  double? width,
  double? height,
  EdgeInsetsGeometry? padding,
}) {
  return showGeneralDialog<String>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'More options',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, animation, secondaryAnimation) {
      return AppDrawer(
        width: width ?? 150,
        height: height,
        position: position,
        items: items,
        padding: padding,
      );
    },
    transitionBuilder: (
      context,
      animation,
      secondaryAnimation,
      child,
    ) {
      final isLeft = position == DrawerPosition.topLeft ||
          position == DrawerPosition.bottomLeft;

      final offsetAnimation = Tween<Offset>(
        begin: isLeft
            ? const Offset(-1, 0)
            : const Offset(1, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        ),
      );

      return SlideTransition(
        position: offsetAnimation,
        child: child,
      );
    },
  );
}