import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/constants/languages.dart';
import 'package:flowchat/core/state/language/language_change_provider.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_left.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LanguageSelectionScreen extends ConsumerStatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  ConsumerState<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState
    extends ConsumerState<LanguageSelectionScreen> {
  final languages = supportedLanguages;

  @override
  Widget build(BuildContext context) {
    final selectedLang = ref.watch(localeProvider);

    return Scaffold(
      body: Padding(
        padding: AppPadding.screenPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.md),

            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      tr(context, "lang_title_small"),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      tr(context, "lang_title_1"),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: 23,
                        height: 1.4,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Text(
                        tr(context, "lang_title_2"),
                        style: Theme.of(
                          context,
                        ).textTheme.displayLarge?.copyWith(fontSize: 23),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(
                    right: AppSpacing.smPlus,
                    top: AppSpacing.lg,
                  ),
                  child: Image.asset(AppAssets.language, width: 35),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),

            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final crossAxisCount = width > 900
                      ? 4
                      : width > 600
                      ? 3
                      : 2;

                  const spacing = AppSpacing.md;

                  final itemWidth =
                      (width - ((crossAxisCount - 1) * spacing)) /
                      crossAxisCount;

                  return SingleChildScrollView(
                    child: Wrap(
                      spacing: spacing,
                      runSpacing: 15,
                      children: languages.asMap().entries.map((entry) {
                        // final isSelected = selectedLang == lang.code;
                        //  final index = entry.key;
                        final index = entry.key;
                        final lang = entry.value;

                        final isSelected = selectedLang == lang.code;
                        return SizedBox(
                           key: ValueKey(lang.code),
                          width: itemWidth,
                          child: StaggeredSlideLeft(
                            delay: index * AppMotion.staggerUnit,
                            child: GestureDetector(
                              onTap: () {
                                ref
                                    .read(localeProvider.notifier)
                                    .changeLanguage(lang.code);
                              },
                              child: Container(
                                height: 60,
                                padding: AppPadding.horizontalmd,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.selection.withValues(
                                          alpha: 0.20,
                                        )
                                      : AppThemeColors.cardColor(context),
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.xsPlus,
                                  ),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.selection.withValues(
                                            alpha: 0.42,
                                          )
                                        : AppThemeColors.borderColor(
                                            context,
                                          ),

                                    width: isSelected ? 1.5 : 0.2,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          lang.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontWeight: isSelected
                                                    ? FontWeight.w600
                                                    : FontWeight.w400,
                                              ),
                                        ),
                                        const SizedBox(height: AppSpacing.xxs),
                                        Text(
                                          lang.nativeName,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    Icon(
                                      isSelected
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                      size: AppIconSize.iconXl,
                                      color: isSelected
                                          ? AppColors.selection
                                          : null,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: AppPadding.xxs,
              child: PrimaryButton(
                text: tr(context, "lang_continueBtn"),
                onPressed: () {
                  context.go(RoutePaths.signup);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
