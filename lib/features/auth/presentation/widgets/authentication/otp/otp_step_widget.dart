import 'package:flowchat/core/widgets/text_fields/otp_text_field.dart';
import 'package:flowchat/features/auth/presentation/providers/otp_provider.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/otp/otp_actions.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/otp/otp_field_section.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/otp/otp_header.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpStepWidget extends ConsumerStatefulWidget {
  const OtpStepWidget({super.key});

  @override
  ConsumerState<OtpStepWidget> createState() => _OtpStepWidgetState();
}

class _OtpStepWidgetState extends ConsumerState<OtpStepWidget> {
  late final OtpController _otpController;

  @override
  void initState() {
    super.initState();
    _otpController = OtpController();
  }

  @override
  void dispose() {
    super.dispose();
  }
  

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const OtpHeader(),

              const SizedBox(height: AppSpacing.xl),

              OtpFieldSection(controller: _otpController),

              const SizedBox(height: AppSpacing.xl),

              OtpResendSection(
                onResend: () {
                  _otpController.clear();
                  ref.read(otpProvider.notifier).resendOtp();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
