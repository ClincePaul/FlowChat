import 'package:animations/animations.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_step_provider.dart';
import 'package:flowchat/features/auth/presentation/view/sign_in_screen.dart';
import 'package:flowchat/features/auth/presentation/viewmodel/authentication/sign_up_step_viewmodel.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/account_info/account_info_step.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/otp/otp_step_widget.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/profile/profile_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignUpScreen extends ConsumerWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(signUpStepProvider);

    return Scaffold(
      body: PageTransitionSwitcher(
      duration: const Duration(milliseconds: 400),
    
        transitionBuilder: (
          Widget child,
          Animation<double> primaryAnimation,
          Animation<double> secondaryAnimation,
        ) {
          return FadeThroughTransition(
            animation: primaryAnimation,
            secondaryAnimation: secondaryAnimation,
            fillColor: Theme.of(context).scaffoldBackgroundColor,
            child: child,
          );
        },
    
        child: KeyedSubtree(
          key: ValueKey(step),
          child: _buildStep(step),
        ),
      ),
    );
  }

  Widget _buildStep(SignUpStep step) {
    switch (step) {
      case SignUpStep.login:
        return const LoginScreen(
          key: ValueKey('login'),
        );
        
      case SignUpStep.email:
        return const EmailStepWidget(
          key: ValueKey('email'),
        );

      case SignUpStep.otp:
        return const OtpStepWidget(
          key: ValueKey('otp'),
        );

      case SignUpStep.profile:
        return const ProfileStepWidget(
          key: ValueKey('profile'),
        );
    }
  }
}
