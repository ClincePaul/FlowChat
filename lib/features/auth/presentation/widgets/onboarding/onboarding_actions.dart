import 'package:flowchat/features/auth/presentation/providers/onboard_provider.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/error_presenter.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:go_router/go_router.dart';

class OnboardingActions extends ConsumerStatefulWidget {
  final PageController controller;

  const OnboardingActions({super.key, required this.controller});

  @override
  ConsumerState<OnboardingActions> createState() => _OnboardingActionsState();
}

class _OnboardingActionsState extends ConsumerState<OnboardingActions> {
  late final TapGestureRecognizer _privacyTap;
  late final TapGestureRecognizer _termsTap;

  @override
  void initState() {
    super.initState();

    final vm = ref.read(onboardingViewModelProvider.notifier);

    _privacyTap = TapGestureRecognizer()
      ..onTap = () async {
        final error = await vm.openPrivacyPolicy();
        if (error != null && mounted) {
          ErrorPresenter.show(context, error.messageKey, error);
        }
      };

    _termsTap = TapGestureRecognizer()
      ..onTap = () async {
        final error = await vm.openTermsOfService();
        if (error != null && mounted) {
          ErrorPresenter.show(context, error.messageKey, error);
        }
      };
  }

  @override
  void dispose() {
    _privacyTap.dispose();
    _termsTap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOpeningLink = ref.watch(
      onboardingViewModelProvider.select((v) => v.isOpeningLink),
    );

    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        Padding(
          padding: AppPadding.sm,
          child: IgnorePointer(
            ignoring: isOpeningLink,
            child: Text.rich(
              TextSpan(
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.normal),
                children: [
                  TextSpan(
                    text: tr(context, "onb_privacy_txt_1"),
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.normal,
                      height: 1.75,
                      fontSize: 12.5
                    ),
                  ),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppThemeColors.linkColor(context),
                      decoration: TextDecoration.underline,
                      decorationColor: AppThemeColors.linkColor(context),
                      height: 1.75,
                      fontSize: 13
                    ),
                    recognizer: _privacyTap,
                  ),
                  TextSpan(
                    text: tr(context, "onb_privacy_txt_2"),
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.normal,
                      height: 1.75,
                      fontSize: 12.5
                    ),
                  ),
                  TextSpan(
                    text: 'Terms of Service',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppThemeColors.linkColor(context),
                      decoration: TextDecoration.underline,
                      decorationColor: AppThemeColors.linkColor(context),
                      height: 1.75,
                      fontSize: 13
                    ),
                    recognizer: _termsTap,
                  ),
                  TextSpan(
                    text: tr(context, "onb_privacy_txt_3"),
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.normal,
                      height: 1.75,
                      fontSize: 12.5
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(left: AppSpacing.md, right:AppSpacing.md,top: AppSpacing.xxs,bottom: AppSpacing.md),
          child: PrimaryButton(
            text: tr(context, "onb_agreeBtn"),
            onPressed: () {
              context.push(RoutePaths.languageSelection);
            },
          ),
        ),
      ],
    );
  }
}
