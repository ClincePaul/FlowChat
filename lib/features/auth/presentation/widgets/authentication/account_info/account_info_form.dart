import 'package:flowchat/core/utils/input_formatters.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/core/widgets/text_fields/primary_text_field.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_provider.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountInfoForm extends ConsumerStatefulWidget {
  final TextEditingController passwordController;
  final TextEditingController emailController;
  final TextEditingController confirmPasswordController;
  final FocusNode passwordFocusNode;
  final FocusNode emailFocusNode;
  final FocusNode confirmPasswordFocusNode;

  const AccountInfoForm({
    super.key,
    required this.passwordController,
    required this.emailController,
    required this.confirmPasswordController,
    required this.emailFocusNode,
    required this.passwordFocusNode,
    required this.confirmPasswordFocusNode,
  });

  @override
  ConsumerState<AccountInfoForm> createState() => _AccountInfoFormState();
}

class _AccountInfoFormState extends ConsumerState<AccountInfoForm> {
  @override
  Widget build(BuildContext context) {
    final passwordError = ref.watch(
      signUpProvider.select((s) => s.passwordError),
    );

    final confirmPasswordError = ref.watch(
      signUpProvider.select((s) => s.confirmPasswordError),
    );

    final emailError = ref.watch(signUpProvider.select((s) => s.emailError));

    final isPasswordVisible = ref.watch(
      signUpProvider.select((s) => s.isPasswordVisible),
    );
     final isConfirmPasswordVisible = ref.watch(
      signUpProvider.select((s) => s.isConfirmPasswordVisible),
    );

    return Column(
      children: [
        StaggeredSlideFade(
          
            delay: 5* AppMotion.staggerUnit,
          child: PrimaryTextField(
            controller: widget.emailController,
            focusNode: widget.emailFocusNode,
            hintText: tr(context, "auth_signup_email_hint"),
            topLabel: tr(context, "auth_signup_email_label"),
            prefixIcon: Icons.email_outlined,
            errorText: emailError != null ? tr(context, emailError) : null,
            onChanged: (value) {
              ref.read(signUpProvider.notifier).onEmailChanged(value);
            },
            onSubmitted: (_) {
              widget.passwordFocusNode.requestFocus();
            },
          ),
        ),

        const SizedBox(height: AppSpacing.smPlus),

        StaggeredSlideFade(
            delay: 6* AppMotion.staggerUnit,
          child: PrimaryTextField(
            controller: widget.passwordController,
            focusNode: widget.passwordFocusNode,
            inputFormatters: [NoWhitespaceFormatter()],
            hintText: 'Password@123',
            topLabel: tr(context, "auth_signup_password_label"),
            obscureText: !isPasswordVisible,
            prefixIcon: Icons.lock_outline,
            suffixIcon: isPasswordVisible
                ? Icons.visibility
                : Icons.visibility_off,
            onSuffixIconTap: () {
              ref.read(signUpProvider.notifier).togglePasswordVisibility();
            },
            errorText: passwordError != null ? tr(context, passwordError) : null,
            onChanged: (value) {
              ref.read(signUpProvider.notifier).onPasswordChanged(value);
            },
             onSubmitted: (_) {
              widget.confirmPasswordFocusNode.requestFocus();
            },
          ),
        ),

        const SizedBox(height: AppSpacing.smPlus),

        StaggeredSlideFade(
            delay: 7* AppMotion.staggerUnit,
          child: PrimaryTextField(
            controller: widget.confirmPasswordController,
            focusNode: widget.confirmPasswordFocusNode,
            inputFormatters: [NoWhitespaceFormatter()],
            hintText: 'Password@123',
            topLabel: tr(context, "auth_signup_confirm_password_label"),
            obscureText: ! isConfirmPasswordVisible,
            prefixIcon: Icons.lock_outline,
            suffixIcon:  isConfirmPasswordVisible
                ? Icons.visibility
                : Icons.visibility_off,
            onSuffixIconTap: () {
              ref.read(signUpProvider.notifier).toggleConfirmPasswordVisibility();
            },
            errorText: confirmPasswordError != null ? tr(context, confirmPasswordError) : null,
            onChanged: (value) {
              ref.read(signUpProvider.notifier).onConfirmPasswordChanged(value);
            },
          ),
        ),

        const SizedBox(height: AppSpacing.lgPlus),

      ],
    );
  }
}
