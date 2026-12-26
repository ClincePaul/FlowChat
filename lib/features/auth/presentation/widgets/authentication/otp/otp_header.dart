import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_provider.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_step_provider.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/circle_btn.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpHeader extends ConsumerWidget {
  const OtpHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
       
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: AppPadding.s,
            child: circleButton(
              context: context,
              icon: Icons.arrow_back,
              onTap: () async {
                FocusManager.instance.primaryFocus?.unfocus();

                await Future<void>.delayed(const Duration(milliseconds: 100));

                ref.read(signUpStepProvider.notifier).back();
              },
            ),
          ),
        ),

        StaggeredSlideFade(
          delay: 2 * AppMotion.staggerUnit,
          child: Text(
            tr(context, "auth_otp_title"),
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        const OtpEmailText(),
      ],
    );
  }
}

class OtpEmailText extends ConsumerWidget {
  const OtpEmailText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final email = ref.watch(signUpProvider.select((s) => s.email));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        StaggeredSlideFade(
          delay: 3 * AppMotion.staggerUnit,
          child: Text(
            tr(context, "auth_otp_subtitle"),
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w400),
          ),
        ),

        const SizedBox(height: AppSpacing.xxs),

        StaggeredSlideFade(
          delay: 4 * AppMotion.staggerUnit,
          child: Text(
            email,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
