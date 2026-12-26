import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flutter/material.dart';

Widget volumeMainOptions({
  required BuildContext context,
  required ValueChanged<String> onOptionTapped,
  required List<String> options,
  required String selectedOption,
}) {
  final selectedIndex = options.indexOf(selectedOption);

  return Padding(
    padding: AppPadding.xs,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = constraints.maxWidth / options.length;

        return SizedBox(
          height: 28,
          child: Stack(
            children: [
              Row(
                children: options.map((option) {
                  final isSelected = option == selectedOption;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        onOptionTapped(option);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Center(
                        child: Text(
                          tr(context, option),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: isSelected
                                ? FontWeight.w500
                                : FontWeight.normal,
                            color: isSelected
                                ? AppColors.audioVolume
                                : null,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                left: selectedIndex * itemWidth +
                    (itemWidth - 40) / 2,
                bottom: 0,
                child: Container(
                  width: 40,
                  height: 2,
                  decoration: BoxDecoration(
                    color: AppColors.audioVolume,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}