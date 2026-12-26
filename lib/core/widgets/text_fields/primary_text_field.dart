import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PrimaryTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final String? topLabel;
  final String? errorText;
  final bool obscureText;
  final bool readOnly;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final int maxLines;
  final double? height;
  final FocusNode? focusNode;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onSuffixIconTap;
  final List<TextInputFormatter>? inputFormatters;
  final double? borderRadius;
  final Color? bgColor;
  final bool showBorder;

  const PrimaryTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.topLabel,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.height,
    this.errorText,
    this.onChanged,
    this.focusNode,
    this.textInputAction,
    this.onSubmitted,
    this.inputFormatters,
    this.onTap,
    this.onSuffixIconTap,
    this.readOnly = false,
    this.borderRadius,
    this.bgColor,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final fillColor = bgColor ?? AppThemeColors.textFieldBgColor(context);

    final fillColor = showBorder
        ? Colors.transparent
        : (bgColor ?? AppThemeColors.cardColor(context));
    final txtFieldHintTxtColor = AppThemeColors.lightColorTxt(context);
    final suffixIconColor = AppThemeColors.textFieldSuffixIconColor(context);
    final prefixIconColor = AppThemeColors.textFieldPrefixIconColor(context);

    final radius = BorderRadius.circular(borderRadius ?? AppRadius.xsPlus);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        /// Top Label
        if (topLabel != null) ...[
          Text(
            topLabel!,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: AppSpacing.xs),
        ],

        /// TextField
        SizedBox(
          height: height ?? 44,
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            obscureText: obscureText,
            readOnly: readOnly,
            maxLines: maxLines,
            inputFormatters: inputFormatters,
            onChanged: onChanged,
            onFieldSubmitted: onSubmitted,
            onTap: onTap,
            onTapOutside: (_) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            cursorColor: prefixIconColor,

            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 13.5,
            ),

            decoration: InputDecoration(
              isDense: true,

              hintText: hintText,
              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                color: txtFieldHintTxtColor,
                fontWeight: FontWeight.w400,
              ),

              /// Prefix Icon
              prefixIcon: prefixIcon != null
                  ? Padding(
                      padding: const EdgeInsets.only(
                        left: AppSpacing.sm,
                        right: AppSpacing.xs,
                      ),
                      child: Icon(
                        prefixIcon,
                        size: AppIconSize.iconLg + 1,
                        color: prefixIconColor,
                      ),
                    )
                  : null,

              prefixIconConstraints: const BoxConstraints(
                minWidth: 25,
                minHeight: 45,
              ),

              /// Suffix Icon
              suffixIcon: suffixIcon != null
                  ? GestureDetector(
                      onTap: onSuffixIconTap,
                      child: Icon(
                        suffixIcon,
                        size: AppIconSize.iconXl,
                        color: suffixIconColor,
                      ),
                    )
                  : null,

              filled: true,
              fillColor: fillColor,

              contentPadding: AppPadding.textFieldContentPadding,

              /// Prevent internal error layout rebuilds
              errorText: null,
              errorStyle: const TextStyle(height: 0, fontSize: 0),

              border: OutlineInputBorder(
                borderRadius: radius,
                borderSide: showBorder
                    ? const BorderSide(color: Colors.black54, width: 1)
                    : BorderSide.none,
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: radius,
                borderSide: showBorder
                    ? const BorderSide(color: Colors.black54, width: 1)
                    : BorderSide.none,
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: radius,
                borderSide: showBorder
                    ? BorderSide(color: prefixIconColor, width: 1.2)
                    : BorderSide.none,
              ),
            ),
          ),
        ),

        /// External Error Text
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.xs),

          Padding(
            padding: AppPadding.horizontalxs,
            child: Text(
              errorText!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,

              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
