import 'package:flowchat/core/widgets/animations/staggered_slide_left.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_in_provider.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_step_provider.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/login/login_form.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/login/login_header.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/login/logn_actions.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _loginEmailController = TextEditingController();
  final _loginPasswordController = TextEditingController();
  final _loginPasswordFocusNode = FocusNode();
  final _loginEmailFocusNode = FocusNode();

  bool _rememberMe = false;

  @override
  void dispose() {
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _loginEmailFocusNode.dispose();
    _loginPasswordFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        _handleBackNavigation();
      },
      child: Scaffold(
        body: Stack(
          children: [
            // Background Ball - Top Right
            Positioned(
              left: -75,
              top: -65,
              child: StaggeredSlideLeft(
                delay: 2 * AppMotion.staggerUnit,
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

            // Background Ball - Middle Left
            Positioned(
              right: -80,
              top: MediaQuery.of(context).size.height * 0.32,
              child: StaggeredSlideLeft(
                delay: 9 * AppMotion.staggerUnit,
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

            // Background Ball - Bottom Right
            Positioned(
              left: -80,
              bottom: -20,
              child: StaggeredSlideLeft(
                delay: 13 * AppMotion.staggerUnit,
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
                    padding: AppPadding.screenPadding.copyWith(
                      top: AppSpacing.xs,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const LoginHeader(),

                        const SizedBox(height: AppSpacing.lg),

                        LoginForm(
                          emailController: _loginEmailController,
                          passwordController: _loginPasswordController,
                          emailFocusNode: _loginEmailFocusNode,
                          passwordFocusNode: _loginPasswordFocusNode,
                        ),

                        const SizedBox(height: AppSpacing.smPlus),

                        LoginActions(
                          onRememberMeClicked: (value) {
                            setState(() {
                              _rememberMe = value;
                            });
                          },
                          rememberMe: _rememberMe,
                          oncreateAccountClicked: _handleBackNavigation,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleBackNavigation() {
    ref.read(signinProvider.notifier).reset();

    _loginEmailController.clear();
    _loginPasswordController.clear();

    _loginEmailFocusNode.unfocus();
    _loginPasswordFocusNode.unfocus();

    setState(() {
      _rememberMe = false;
    });

    ref.read(signUpStepProvider.notifier).back();
  }
}
