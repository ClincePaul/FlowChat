import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_rotate.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
         const SizedBox(height: AppSpacing.s),
        StaggeredRotateFadeScale(
          delay: 2 * AppMotion.staggerUnit,
          child: Image.asset(
            AppAssets.appIcon,
            height: 90,
            fit: BoxFit.contain,
            width: double.infinity,
            cacheWidth: 180,
          ),
        ),
       const SizedBox(height: AppSpacing.xxs),
        // Header
        StaggeredSlideFade(
          delay: 3 * AppMotion.staggerUnit,
          child: Text(
            tr(context, 'login'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        StaggeredSlideFade(
          delay: 4 * AppMotion.staggerUnit,
          child: Text(
            tr(context, 'login_description'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 12.5
            ),
          ),
        ),
      ],
    );
  }
}
