import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class BottomSheetHeader extends StatelessWidget {
  final String? fileName;
  final VoidCallback? onClose;
  final Color buttonColor;
  final Color iconColor;
  final IconData? headerIcon;
  final String headingMainTxt;
  final String? headingSubTxt;
  final bool showCloseButton;
  final TextStyle? mainTxtStyle;

  const BottomSheetHeader({
    super.key,
    this.fileName,
    this.onClose,
    required this.buttonColor,
    required this.iconColor,
    this.headerIcon,
    required this.headingMainTxt,
    this.headingSubTxt,
    this.showCloseButton = true,
    this.mainTxtStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (headerIcon != null) ...[
          shapeButton(
            context,
            headerIcon!,
            isSelected: false,
            onTap: () {},
            iconPadding: AppSpacing.s,
            buttonColorValue: buttonColor,
            iconColorValue: iconColor,
          ),
    
          const SizedBox(width: AppSpacing.sm),
        ],
    
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                headingMainTxt,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: mainTxtStyle ?? Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 12.5,
                ),
              ),
    
              if (headingSubTxt != null) ...[
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  headingSubTxt!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.normal,
                    fontSize: 10,
                  ),
                ),
              ],
            ],
          ),
        ),
     
     if(showCloseButton == true)
        shapeButton(
          context,
          Icons.close,
          isSelected: false,
          onTap: onClose != null
              ? () {
                  onClose!();
                }
              : () {
                  Navigator.pop(context);
                },
          iconPadding: AppSpacing.s,
          buttonColorValue: buttonColor,
          iconColorValue: iconColor,
        ),
      ],
    );
  }
}
