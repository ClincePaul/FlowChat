import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_left.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_provider.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_step_provider.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/account_info/account_info_actions.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/account_info/account_info_form.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/account_info/account_info_header.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class EmailStepWidget extends ConsumerStatefulWidget {
  const EmailStepWidget({super.key});

  @override
  ConsumerState<EmailStepWidget> createState() => _EmailStepWidgetState();
}

class _EmailStepWidgetState extends ConsumerState<EmailStepWidget> {
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final passwordFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final formState = ref.read(signUpProvider);

      passwordController.text = formState.password;
      confirmPasswordController.text = formState.confirmPassword;
      emailController.text = formState.email;
    });
  }

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    confirmPasswordController.dispose();
    passwordFocusNode.dispose();
    emailFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: -75,
          top: -65,
          child: StaggeredSlideLeft(
            delay: 1 * AppMotion.staggerUnit,
            isFromRight: true,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: AppThemeColors.loginScreenBallColor(context),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        Positioned(
          left: -80,
          top: MediaQuery.of(context).size.height * 0.32,
          child: StaggeredSlideLeft(
            delay: 9 * AppMotion.staggerUnit,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: AppThemeColors.loginScreenBallColor(context),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        /// Background Ball - Bottom Right
        Positioned(
          right: -80,
          bottom: -20,
          child: StaggeredSlideLeft(
            delay: 13 * AppMotion.staggerUnit,
            isFromRight: true,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: AppThemeColors.loginScreenBallColor(context),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

        Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: AppPadding.screenPadding.copyWith(top: AppSpacing.xs),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AccountInfoHeader(),

                    const SizedBox(height: AppSpacing.md),

                    AccountInfoForm(
                      emailController: emailController,
                      emailFocusNode: emailFocusNode,
                      passwordController: passwordController,
                      passwordFocusNode: passwordFocusNode,
                      confirmPasswordController: confirmPasswordController,
                      confirmPasswordFocusNode: confirmPasswordFocusNode,
                    ),

                    const SizedBox(height: AppSpacing.xs),

                    const AccountInfoActions(),
                  ],
                ),
              ),
            ),

            // Always stays at the bottom of the available screen.
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.md,
                right: AppSpacing.md,
                bottom: AppSpacing.sm,
                top: AppSpacing.sm,
              ),
              child: StaggeredSlideFade(
                delay: 12 * AppMotion.staggerUnit,
                child: _buildLoginText(context, ref),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Widget _buildLoginText(BuildContext context,WidgetRef ref) {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      style: Theme.of(context).textTheme.bodyMedium,
      children: [
        TextSpan(
          text: tr(context, "auth_signup_already_have_account"),
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            fontWeight: FontWeight.normal,
            height: 1.5,
            fontSize: 11.5
          ),
        ),
        const WidgetSpan(child: SizedBox(width: AppSpacing.s)),
        TextSpan(
          text: 'Log in',
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            color: AppThemeColors.linkColor(context),
            decoration: TextDecoration.underline,
            decorationColor: AppThemeColors.linkColor(context),
            height: 1.5,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
             // context.push(RoutePaths.login);
             ref.read(signUpStepProvider.notifier).goToLogin();
            },
        ),
      ],
    ),
  );
}
