import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyState extends StatelessWidget {
  final String? animationPath;
  final String? errorimage;
  final String title;
  final String description;
  final double? iconHeight;
  final double? iconWidth;
  final double? titleFontSize;
  final double? descriptionFontSize;
  const EmptyState({
    super.key,
    this.animationPath,
    this.errorimage,
    required this.title,
    required this.description,
    this.iconHeight,
    this.iconWidth,
    this.titleFontSize,
    this.descriptionFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if(errorimage != null)...[
            Image.asset(
              errorimage!,
              width: iconWidth ?? 205,
              height: iconHeight ?? 150,
              fit: BoxFit.contain,
            )
          ]else...[
             Lottie.asset(
            animationPath ?? AppAssets.noData,
            width: iconWidth ?? 200,
            height: iconHeight ?? 200,
            fit: BoxFit.contain,
            repeat: false,
          ),
          
          ],

          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w500 , fontSize: titleFontSize),
          ),

          const SizedBox(height: AppSpacing.xs),

          Text(
            description,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal,fontSize: descriptionFontSize),
          ),
        ],
      ),
    );
  }
}
