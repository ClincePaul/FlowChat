import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/core/widgets/text_fields/otp_text_field.dart';
import 'package:flowchat/features/auth/presentation/providers/otp_provider.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_step_provider.dart';
import 'package:flowchat/features/auth/presentation/viewmodel/authentication/sign_up_step_viewmodel.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpFieldSection extends ConsumerWidget {
  final OtpController controller;

  const OtpFieldSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(signUpStepProvider);

    final errorData = ref.watch(
      otpProvider.select(
        (state) => (message: state.errorMessage, count: state.errorCount),
      ),
    );

    final errorMessage = errorData.message;

    return Column(
      children: [
        StaggeredSlideFade(
           delay: 5* AppMotion.staggerUnit,
          child: SizedBox(
            width: 290,
            child: OtpTextField(
              controller: controller,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              length: 5,
              autoFocusFirstField: step == SignUpStep.otp,
              borderColor: errorMessage != null ? AppColors.error : null,
              onCompleted: (otp) async {
                FocusScope.of(context).unfocus();
          
                if (!context.mounted) return;
          
                final isValid = ref.read(otpProvider.notifier).verifyOtp(otp);
          
                if (isValid) {
                  await Future<void>.delayed(const Duration(milliseconds: 400));
          
                  if (!context.mounted) return;
          
                  ref.read(signUpStepProvider.notifier).goToProfile();
                } else {
                  await HapticUtils.error();
                }
              },
            ),
          ),
        ),

        if (errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child:
                SizedBox(
                      width: 290,
                      child: Text(
                        tr(context, errorMessage),
                        textAlign: TextAlign.left,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall!.copyWith(color: AppColors.error),
                      ),
                    )
                    .animate(key: ValueKey(errorData.count))
                    .shakeX(
                      hz: 4,
                      amount: 10,
                      duration: const Duration(milliseconds: 400),
                    ),
          ),
      ],
    );
  }
}
