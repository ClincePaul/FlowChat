import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/features/auth/presentation/providers/otp_provider.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpResendSection extends ConsumerWidget {
  final VoidCallback onResend;

  const OtpResendSection({
    super.key,
    required this.onResend,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seconds = ref.watch(
      otpProvider.select((state) => state.secondsRemaining),
    );

    final canResend = seconds == 0;

    return Column(
      children: [
        StaggeredSlideFade(
           delay: 6* AppMotion.staggerUnit,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                tr(context, "auth_otp_resend_prefix"),
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                "${tr(context, "auth_otp_resend_timer")}${seconds}s",
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.info,
                    ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        StaggeredSlideFade(
           delay: 7* AppMotion.staggerUnit,
          child: SizedBox(
            width: 400,
            child: PrimaryButton(
              text: tr(context, "auth_otp_resend_button"),
              onPressed: canResend ? onResend : null,
            ),
          ),
        ),
      ],
    );
  }
}
