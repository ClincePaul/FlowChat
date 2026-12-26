import 'package:flowchat/core/models/menu/app_menu_items.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final double width;
  final double? height;
  final DrawerPosition position;
  final List<AppMenuItem> items;
  // final Function(String id) onSelected;
  final EdgeInsetsGeometry? padding;

  const AppDrawer({
    super.key,
    required this.width,
    required this.height,
    required this.position,
    required this.items,
    // required this.onSelected,
    this.padding,
  });

  Alignment get alignment {
    switch (position) {
      case DrawerPosition.topLeft:
        return Alignment.topLeft;

      case DrawerPosition.topRight:
        return Alignment.topRight;

      case DrawerPosition.bottomLeft:
        return Alignment.bottomLeft;

      case DrawerPosition.bottomRight:
        return Alignment.bottomRight;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Align(
      alignment: alignment,
      child: SafeArea(
        child: Material(
          color: Colors.transparent,
          child: Padding(
            padding: padding ?? EdgeInsets.zero,
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: AppThemeColors.appBottomSheetBgColor(context),
                borderRadius: BorderRadius.circular(AppRadius.xsPlus),
              ),
              child: Column(
                children: items.map((item) {
                  return InkWell(
                    onTap: () {
                      // Navigator.pop(context);
                      // onSelected(item.id);
                      Navigator.of(context).pop(item.id);
                    },
                    child: SizedBox(
                      height: 46,
                      child: Padding(
                        padding: AppPadding.horizontalsm,
                        child: Row(
                          children: [
                            SizedBox(
                              width: 24,
                              child: Center(
                                child: Icon(
                                  item.icon,
                                  size: AppIconSize.iconLg,
                                  color:
                                      AppThemeColors.imgPreviewDrawerIconColor(
                                        context,
                                      ),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                item.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium!.copyWith(
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
