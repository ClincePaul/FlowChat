import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final List<Widget> items;
  final Function(int index) onIconClicked;
  final Color screenBgColor;
  final double? height;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onIconClicked,
    required this.screenBgColor,
    this.height
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 60,
      color: screenBgColor,
      padding: const EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.xs),

      child: Row(
        children: List.generate(items.length, (index) {
          return Expanded(
            child: InkWell(
              onTap: () async {
                if (index != currentIndex) {
                  await HapticUtils.tap();
                  onIconClicked(index);
                }
              },
              child: Center(child: items[index]),
            ),
          );
        }),
      ),
    );
  }
}

