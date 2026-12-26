import 'package:flowchat/core/widgets/animations/staggered_slide_left.dart';
import 'package:flowchat/features/auth/presentation/providers/profile_provider.dart';
import 'package:flowchat/features/auth/presentation/providers/sign_up_step_provider.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/profile/profile_actions.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/profile/profile_form.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/profile/profile_header.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ProfileStepWidget extends ConsumerStatefulWidget {
  const ProfileStepWidget({super.key});

  @override
  ConsumerState<ProfileStepWidget> createState() => _ProfileStepWidgetState();
}

class _ProfileStepWidgetState extends ConsumerState<ProfileStepWidget> {
  late final TextEditingController _countryCodeController;
  late final FocusNode nameFocusNode;
  late final FocusNode lastNameFocuNode;
  late final FocusNode phoneFocuNode;

  @override
  void initState() {
    super.initState();

    _countryCodeController = TextEditingController();
    nameFocusNode = FocusNode();
    lastNameFocuNode = FocusNode();
    phoneFocuNode = FocusNode();
  }

  @override
  void dispose() {
    _countryCodeController.dispose();
    nameFocusNode.dispose();
    lastNameFocuNode.dispose();
    phoneFocuNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        _handleBackNavigation();
      },
      child: Stack(
        children: [
             Positioned(
          left: -75,
          top: -65,
          child: StaggeredSlideLeft(
            delay: 1 * AppMotion.staggerUnit,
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

        /// Background Ball - Bottom Right
        Positioned(
          left: -80,
          bottom: -40,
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

          Padding(
            padding: AppPadding.screenPadding,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                   
                    child: Column(
                      children: [
                        // ============================================================
                        // HEADER
                        // ============================================================
                         ProfileHeader(
                          onBackClicked: _handleBackNavigation
                        ),
          
                        const SizedBox(height: AppSpacing.sm),
                        // ============================================================
                        // FORM
                        // ============================================================
          
                      
                        ProfileForm(
                          countryCodeController: _countryCodeController,
                          nameFocusNode: nameFocusNode,
                          lastNameFocuNode: lastNameFocuNode,
                          phoneNoFocusNode: phoneFocuNode,
                        ),
                      ],
                    ),
                  ),
                ),
          
                // ============================================================
                // CONTINUE BUTTON
                // ============================================================
                //const SizedBox(height: AppSpacing.md),
                const ProfileActions(),
                
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleBackNavigation() async {
  FocusScope.of(context).unfocus();

  await Future<void>.delayed(const Duration(milliseconds: 200));

  if (!mounted) return;

  ref.read(profileViewModelProvider.notifier).clear();
  ref.read(signUpStepProvider.notifier).back();
}
}
