import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_in_provider.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginActions extends ConsumerWidget {
  final void Function(bool) onRememberMeClicked;
  final VoidCallback oncreateAccountClicked;
  final bool rememberMe;
  const LoginActions({
    super.key,
    required this.onRememberMeClicked,
    required this.oncreateAccountClicked,
    required this.rememberMe,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final formState = ref.watch(signUpProvider);

    return Column(
      children: [
        StaggeredSlideFade(
          delay: 7 * AppMotion.staggerUnit,
          child: Row(
            children: [
              SizedBox(
                height: 24,
                width: 24,
                child: Transform.scale(
                  scale: 0.93,
                  child: Checkbox(
                    value: rememberMe,
                    onChanged: (value) {
                      onRememberMeClicked(value ?? false);
                    },
                    activeColor: AppColors.selection,
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.xxs),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: AppSpacing.xxs),

              Text(
                tr(context, 'remember_me'),
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 12.5,
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {
                  // Navigate to Forgot Password
                },
                child: Text(
                  tr(context, 'forgot_password'),
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 11.5,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // Login Button
        StaggeredSlideFade(
          delay: 8 * AppMotion.staggerUnit,
          child: PrimaryButton(
            text: tr(context, 'login'),
            height: 50,
            onPressed: () async {
              final isValid = ref.read(signinProvider.notifier).validate();

              if (!isValid) {
                await HapticUtils.error();
                return;
              }

              FocusScope.of(context).unfocus();

              await Future<void>.delayed(const Duration(milliseconds: 400));

              // TODO: Proceed with login
            },
          ),
        ),

        const SizedBox(height: AppSpacing.xxl),
        StaggeredSlideFade(
          delay: 9 * AppMotion.staggerUnit,
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: Theme.of(context).textTheme.bodyMedium,
              children: [
                TextSpan(
                  text: tr(context, 'dont_have_account'),
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                  ),
                ),
                const WidgetSpan(child: SizedBox(width: AppSpacing.s)),
                TextSpan(
                  text: 'Create Account',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: AppThemeColors.linkColor(context),
                    decoration: TextDecoration.underline,
                    decorationColor: AppThemeColors.linkColor(context),
                    height: 1.5,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      // ref.read(signUpStepProvider.notifier).back();
                      oncreateAccountClicked.call();
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
