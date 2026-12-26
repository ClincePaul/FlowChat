// import 'dart:io';
// import 'package:flowchat/core/utils/tr.dart';
// import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
// import 'package:flowchat/features/media/image_editor/utils/image_filter_utils.dart';
// import 'package:flowchat/theme/base/app_padding.dart';
// import 'package:flowchat/theme/base/app_spacing.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class LooksOptionsRow extends ConsumerWidget {
//   final File imageFile;

//   const LooksOptionsRow({
//     super.key,
//     required this.imageFile,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final vm = ref.read(editViewModelProvider.notifier);

//     /// Only watch required values
//     final presets = ref.watch(
//       editViewModelProvider.select((s) => s.presets),
//     );

//     final currentPreset = ref.watch(
//       editViewModelProvider.select((s) => s.currentPreset),
//     );

//     return SizedBox(
//       height: 90,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         padding: AppPadding.horizontalsm,
//         itemCount: presets.length,
//         separatorBuilder: (context, index) =>
//             const SizedBox(width: AppSpacing.md),

//         itemBuilder: (_, index) {
//           final preset = presets[index];

//           final isSelected = currentPreset?.id == preset.id;

//           return GestureDetector(
//             onTap: () => vm.selectPreset(preset),

//             child: Column(
//               children: [
//                 Container(
//                   width: 65,
//                   height: 65,
//                   clipBehavior: Clip.hardEdge,

//                   decoration: BoxDecoration(
//                     border: isSelected
//                         ? Border.all(
//                             color: Colors.blue,
//                             width: 2,
//                           )
//                         : Border.all(
//                             color: Colors.grey.shade200,
//                             width: 0.3,
//                           ),
//                   ),

//                   child: RepaintBoundary(
//                     child: ColorFiltered(
//                       colorFilter:
//                           ImageFilterUtils.buildFilters(preset),

//                       child: Image.file(
//                         imageFile,
//                         fit: BoxFit.cover,

//                         /// IMPORTANT PERFORMANCE FIX
//                         cacheWidth: 100,
//                         cacheHeight: 100,

//                         filterQuality: FilterQuality.low,
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: AppSpacing.xs),

//                 Text(
//                   tr(context, preset.name),

//                   style: Theme.of(context)
//                       .textTheme
//                       .bodySmall
//                       ?.copyWith(
//                         fontWeight: FontWeight.normal,
//                       ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/features/media/image_editor/utils/image_filter_utils.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LooksOptionsRow extends ConsumerWidget {
  final File imageFile;

  const LooksOptionsRow({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(editViewModelProvider.notifier);

    final presets = ref.watch(editViewModelProvider.select((s) => s.presets));

    final currentPreset = ref.watch(
      editViewModelProvider.select((s) => s.currentPreset),
    );

    return Padding(
      padding: AppPadding.verticalxs,
      child: SizedBox(
        height: 100,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: AppPadding.horizontalsm,
          itemCount: presets.length,
          separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.md),
          itemBuilder: (_, index) {
            final preset = presets[index];
            final isSelected = currentPreset?.id == preset.id;
      
            return GestureDetector(
              onTap: () => vm.selectPreset(preset),
              child: Container(
                width: 105,
                height: 100,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.xs),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    RepaintBoundary(
                      child: ColorFiltered(
                        colorFilter: ImageFilterUtils.buildFilters(preset),
                        child: Image.file(
                          imageFile,
                          fit: BoxFit.cover,
                          cacheWidth: 480,
                          cacheHeight: 460,
                          filterQuality: FilterQuality.low,
                        ),
                      ),
                    ),
                    Container(color: Colors.black.withValues(alpha: 0.08)),
                    // Favorite / selected indicator at top-left
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        padding: AppPadding.xs,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.selection
                              : Colors.black.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(AppRadius.xxs),
                        ),
                        child: Icon(
                          isSelected ? Icons.star : Icons.star_outline_rounded,
                          size: AppIconSize.iconSm,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    // Preset name at the bottom
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(left: AppSpacing.s,right: AppSpacing.s,top: AppSpacing.xs+1,bottom: AppSpacing.xs+1,),
                        color: isSelected
                            ? AppColors.selection
                            : Colors.black.withValues(alpha: 0.5),
                        child: Text(
                          tr(context, preset.name),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.left,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
