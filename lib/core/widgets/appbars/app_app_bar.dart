import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Color? backgroundColor;
  final String title;
  final IconData? leadingIcon;
  final VoidCallback? onLeadingTap;
  final List<Widget>? actions;

  const AppAppBar({
    super.key,
    required this.title,
    this.backgroundColor,
    this.leadingIcon,
    this.onLeadingTap,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      backgroundColor:
          backgroundColor ??
          Theme.of(context).scaffoldBackgroundColor, // ✅ force white
      surfaceTintColor: Colors.transparent, // ✅ remove Material 3 tint
      elevation: 0,
      titleSpacing: 0,
      leadingWidth: 42,
      titleTextStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
        fontWeight: FontWeight.w400,
        fontSize: 19,
      ),

      leading: Padding(
        padding: AppPadding.horizontalsm,
        child: AppIconButton(
          containerSize: 38,
          icon: leadingIcon ?? Icons.arrow_back,
          onTap: onLeadingTap ?? () => context.pop(),
        ),
      ),

      // ✅ Title
      title: Text(
        title,
        style: theme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.normal,
        ),
      ),

      actions: actions ?? [],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
