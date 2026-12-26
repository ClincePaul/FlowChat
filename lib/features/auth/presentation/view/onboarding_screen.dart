import 'package:flowchat/features/auth/presentation/providers/onboard_provider.dart';
import 'package:flowchat/features/auth/presentation/widgets/onboarding/onboarding_actions.dart';
import 'package:flowchat/features/auth/presentation/widgets/onboarding/onboarding_indicator.dart';
import 'package:flowchat/features/auth/presentation/widgets/onboarding/onboarding_pager.dart';
import 'package:flowchat/theme/App_widgets_theme.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/features/auth/presentation/viewmodel/onboard/onboard_viewmodel.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends ConsumerState<OnboardingScreen> {
  late final PageController _controller;
  late final OnboardingViewModel vm;

  final int pageCount = 4;

  @override
  void initState() {
    super.initState();

    _controller = PageController();
    vm = ref.read(onboardingViewModelProvider.notifier);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm.startAutoSlide(
        controller: _controller,
        pageCount: pageCount,
      );
    });
  }

  void _restartAutoSlide() {
    vm.stopAutoSlide();
    vm.startAutoSlide(
      controller: _controller,
      pageCount: pageCount,
    );
  }

  @override
  void dispose() {
    vm.stopAutoSlide();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemeColors.screenBgColor(context),
      body: Column(
        children: [
          Expanded(
            child: OnboardingPager(
              controller: _controller,
              onPageInteractionEnd: _restartAutoSlide,
            ),
          ),

           OnboardingIndicator(
            controller: _controller,
            count: pageCount,
          ),

          const SizedBox(height: AppSpacing.xs),

          OnboardingActions(controller: _controller),
        ],
      ),
    );
  }
}

