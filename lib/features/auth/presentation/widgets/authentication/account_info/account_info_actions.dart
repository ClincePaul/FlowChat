import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_provider.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_step_provider.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountInfoActions extends ConsumerWidget {
  const AccountInfoActions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final formState = ref.watch(signUpProvider);

    return Column(
      children: [
        /// Verify Button
        StaggeredSlideFade(
          delay: 8* AppMotion.staggerUnit,
          child: PrimaryButton(
            height: 50,
            text: tr(context, "auth_signup_verify_button"),
            onPressed: () async {
              final isValid = ref.read(signUpProvider.notifier).validate();
          
              if (!isValid) {
                await HapticUtils.error();
                return;
              }
          
              FocusScope.of(context).unfocus();
          
              await Future<void>.delayed(const Duration(milliseconds: 400));
          
              ref.read(signUpStepProvider.notifier).goToOtp();
            },
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        /// Divider Text
        StaggeredSlideFade(
          delay: 9* AppMotion.staggerUnit,
          child: Text(
            tr(context, "auth_signup_divider_text"),
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontWeight: FontWeight.normal,
              color: AppThemeColors.signUpScreenOrTxtColor(context),
            ),
            textAlign: TextAlign.center,
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        Column(
          children: [
            // Continue with Google
            StaggeredSlideFade(
              delay: 10* AppMotion.staggerUnit,
              child: GestureDetector(
                onTap: () {
                  ref.read(signUpStepProvider.notifier).goToProfile();
                },
                child: SizedBox(
                  width: double.infinity,
                  height: 47,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppThemeColors.cardColor(context),
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.googleIcon, width: 24, height: 24),
                        const SizedBox(width: AppSpacing.s),
                        Text(
                          tr(context, "sign_up_with_google"),
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            // Continue with Facebook
            StaggeredSlideFade(
              delay: 11* AppMotion.staggerUnit,
              child: SizedBox(
                width: double.infinity,
                height: 47,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppThemeColors.cardColor(context),
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppAssets.faceBookIcon, width: 26, height: 26),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        tr(context, "sign_up_with_facebook"),
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
