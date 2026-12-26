import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/input_formatters.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/glass_shimmer.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/core/widgets/bottom_sheets/country/country_picker_sheet.dart';
import 'package:flowchat/core/widgets/info/info_warning_card.dart';
import 'package:flowchat/core/widgets/text_fields/primary_text_field.dart';
import 'package:flowchat/features/auth/presentation/providers/profile_provider.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileForm extends ConsumerWidget {
  final FocusNode nameFocusNode;
  final FocusNode lastNameFocuNode;
  final FocusNode phoneNoFocusNode;
  final TextEditingController countryCodeController;

  const ProfileForm({
    super.key,
    required this.nameFocusNode,
    required this.lastNameFocuNode,
    required this.phoneNoFocusNode,
    required this.countryCodeController,
  });

  void _openCountryPicker(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!context.mounted) return;

      showAppBottomSheet(
        context: context,
        child: const FractionallySizedBox(
          heightFactor: 0.90,
          child: CountryPickerSheet(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileViewModelProvider);
    if (countryCodeController.text != profile.countryCode) {
      countryCodeController.text = profile.countryCode;
    }
    final nameError = ref.watch(
      profileViewModelProvider.select((s) => s.nameError),
    );

    final lastNameError = ref.watch(
      profileViewModelProvider.select((s) => s.lastNameError),
    );

    return Padding(
      padding: AppPadding.horizontalxxs,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StaggeredSlideFade(
            delay: 7 * AppMotion.staggerUnit,
            child: PrimaryTextField(
              topLabel: tr(context, "profile_name_label"),
              focusNode: nameFocusNode,
              hintText: tr(context, "profile_name_hint"),
              prefixIcon: Icons.person_outline,
              onChanged: (value) {
                ref.read(profileViewModelProvider.notifier).updateName(value);
              },
              errorText: nameError != null && nameError.isNotEmpty
                  ? tr(context, nameError)
                  : null,
              onSubmitted: (value) {
                lastNameFocuNode.requestFocus();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.smPlus),
          StaggeredSlideFade(
            delay: 8 * AppMotion.staggerUnit,
            child: PrimaryTextField(
              topLabel: tr(context, "profile_last_name_label"),
              focusNode: lastNameFocuNode,
              hintText: tr(context, "profile_last_name_hint"),
              prefixIcon: Icons.person_outline,
              onChanged: (value) {
               ref.read(profileViewModelProvider.notifier).updateLastName(value);
              },
              errorText: lastNameError != null && lastNameError.isNotEmpty
                  ? tr(context, lastNameError)
                  : null,
              onSubmitted: (value) {
                phoneNoFocusNode.requestFocus();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.smPlus),
          Row(
            children: [
              StaggeredSlideFade(
                delay: 9 * AppMotion.staggerUnit,
                child: SizedBox(
                  width: 85,
                  child: PrimaryTextField(
                    topLabel: tr(context, "profile_country_code"),
                    readOnly: true,
                    onTap: () {
                      _openCountryPicker(context);
                    },
                    controller: countryCodeController,
                    hintText: tr(context, "profile_country_code"),
                    prefixIcon: Icons.map_outlined, //MdiIcons.phone,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: StaggeredSlideFade(
                  delay: 9 * AppMotion.staggerUnit,
                  child: PrimaryTextField(
                    focusNode: phoneNoFocusNode,
                    topLabel: tr(context, "profile_phone_label"),
                    hintText: tr(context, "profile_phone_hint"),
                    prefixIcon: Icons.phone_outlined, //MdiIcons.phone,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      MaxLengthFormatter(17),
                    ],
                    onChanged: (value) {
                      ref
                          .read(profileViewModelProvider.notifier)
                          .updatePhone(value);
                    },
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lgMedium),
          StaggeredSlideFade(
            delay: 10 * AppMotion.staggerUnit,
            child: GlassShimmer(
              child: InfoWarningCard(
                title: tr(context, "profile_secure_title"),
                message: tr(context, "profile_secure_message"),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }
}
