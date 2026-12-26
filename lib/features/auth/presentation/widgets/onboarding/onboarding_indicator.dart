import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flowchat/core/state/theme/ui_theme_provider.dart';

class OnboardingIndicator extends ConsumerWidget {
  final PageController controller;
  final int count;

  const OnboardingIndicator({
    super.key,
    required this.controller,
    required this.count,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeColor = ref.watch(uiThemeProvider);

    return SmoothPageIndicator(
      controller: controller,
      count: count,
      effect: ExpandingDotsEffect(
        dotHeight: 7,
        dotWidth: 7,
        expansionFactor: 5,
        spacing: 6,
        activeDotColor: activeColor,
      ),
    );
  }
}