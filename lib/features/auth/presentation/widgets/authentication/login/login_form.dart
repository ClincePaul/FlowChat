import 'package:flowchat/core/utils/input_formatters.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/core/widgets/text_fields/primary_text_field.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_in_provider.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginForm extends ConsumerStatefulWidget {
  final TextEditingController passwordController;
  final TextEditingController emailController;
  final FocusNode passwordFocusNode;
  final FocusNode emailFocusNode;

  const LoginForm({
    super.key,
    required this.passwordController,
    required this.emailController,
    required this.emailFocusNode,
    required this.passwordFocusNode,
  });

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  @override
  Widget build(BuildContext context) {
    final emailError = ref.watch(
      signinProvider.select((s) => s.emailError),
    );

    final passwordError = ref.watch(
      signinProvider.select((s) => s.passwordError),
    );

    final isPasswordVisible = ref.watch(
      signinProvider.select((s) => s.isPasswordVisible),
    );

    return Column(
      children: [
        // Email Field
        StaggeredSlideFade(
          delay: 5 * AppMotion.staggerUnit,
          child: PrimaryTextField(
            controller: widget.emailController,
            focusNode: widget.emailFocusNode,
            hintText: tr(context, "auth_signup_email_hint"),
            topLabel: tr(context, "auth_signup_email_label"),
            prefixIcon: Icons.email_outlined,
            errorText: emailError != null ? tr(context, emailError) : null,
            onChanged: (value) {
              ref.read(signinProvider.notifier).onEmailChanged(value);
            },
            onSubmitted: (_) {
              widget.passwordFocusNode.requestFocus();
            },
          ),
        ),

        const SizedBox(height: AppSpacing.smPlus),

        // Password Field
        StaggeredSlideFade(
          delay: 6 * AppMotion.staggerUnit,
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
              ref.read(signinProvider.notifier).togglePasswordVisibility();
            },
            errorText: passwordError != null
                ? tr(context, passwordError)
                : null,
            onChanged: (value) {
              ref.read(signinProvider.notifier).onPasswordChanged(value);
            },
          ),
        ),


      ],
    );
  }
}
