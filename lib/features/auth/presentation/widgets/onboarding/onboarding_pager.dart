import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/auth/presentation/providers/onboard_provider.dart';
import 'package:flowchat/features/auth/presentation/widgets/onboarding/onboarding_content.dart';
import 'package:flowchat/features/auth/data/model/onboarding_data.dart';
import 'package:flowchat/core/constants/app_assets.dart';

class OnboardingPager extends ConsumerStatefulWidget {
  final PageController controller;
  final VoidCallback onPageInteractionEnd;

  const OnboardingPager({
    super.key,
    required this.controller,
    required this.onPageInteractionEnd,
  });

  @override
  ConsumerState<OnboardingPager> createState() => _OnboardingPagerState();
}

class _OnboardingPagerState extends ConsumerState<OnboardingPager> {
  final List<String> _images = [
    AppAssets.onboardWelcome,
    AppAssets.onboardSecurity,
    AppAssets.onboardMeeting,
    AppAssets.onboardStayConnected,
  ];

  bool _imagesPrecached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_imagesPrecached) {
      _precacheImages();
      _imagesPrecached = true;
    }
  }

  void _precacheImages() {
    for (final image in _images) {
      precacheImage(
        ResizeImage(
          AssetImage(image),
          width: 800, 
        ),
        context,
      );
    }
  }

  List<OnboardingData> _buildPages(BuildContext context) {
    return [
      OnboardingData(
        image: _images[0],
        title: tr(context, "onb_title_1"),
        description: tr(context, "onb_desc_1"),
      ),
      OnboardingData(
        image: _images[1],
        title: tr(context, "onb_title_2"),
        description: tr(context, "onb_desc_2"),
      ),
      OnboardingData(
        image: _images[2],
        title: tr(context, "onb_title_3"),
        description: tr(context, "onb_desc_3"),
      ),
      OnboardingData(
        image: _images[3],
        title: tr(context, "onb_title_4"),
        description: tr(context, "onb_desc_4"),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.read(onboardingViewModelProvider.notifier);

    final pages = _buildPages(context);

    return RepaintBoundary(
      child: GestureDetector(
        onPanDown: (_) => vm.stopAutoSlide(),
        onPanCancel: widget.onPageInteractionEnd,
        onPanEnd: (_) => widget.onPageInteractionEnd(),
        child: PageView.builder(
          key: const PageStorageKey("onboarding_pager"),

          controller: widget.controller,

          allowImplicitScrolling: true,

          itemCount: pages.length,

          onPageChanged: vm.updateIndex,

          itemBuilder: (context, index) {
            final page = pages[index];

            return RepaintBoundary(
              child: OnboardingContent(
                imagePath: page.image,
                title: page.title,
                description: page.description,
              ),
            );
          },
        ),
      ),
    );
  }
}
