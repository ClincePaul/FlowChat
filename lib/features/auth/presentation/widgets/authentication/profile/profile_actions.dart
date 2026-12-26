// import 'package:flowchat/core/utils/tr.dart';
// import 'package:flowchat/core/utils/vibrate_utils.dart';
// import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
// import 'package:flowchat/core/widgets/buttons/primary_button.dart';
// import 'package:flowchat/features/auth/presentation/providers/profile_provider.dart';
// import 'package:flowchat/theme/animations/app_motion.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class ProfileActions extends ConsumerWidget {
//   const ProfileActions({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return StaggeredSlideFade(
//       delay: 11 * AppMotion.staggerUnit,
//       child: SizedBox(
//         width: double.infinity,
//         child: PrimaryButton(
//           text: tr(context, "profile_continue_btn"),
//            onPressed: () async {
//             final isValid =
//                 ref.read(profileViewModelProvider.notifier).validate();
      
//             if (!isValid) {
//               await HapticUtils.error();
//               return;
//             }
      
//             FocusScope.of(context).unfocus();
      
//             // ref.read(signUpStepProvider.notifier).finish();
//           },
//         ),
//       ),
//     );
//   }
// }
//above is teh orginal ------------------------------------------------------------------------



//below is for audio=-===========================================================================
import 'dart:io';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfileActions extends ConsumerStatefulWidget {
  const ProfileActions({super.key});

  @override
  ConsumerState<ProfileActions> createState() => _ProfileActionsState();
}

class _ProfileActionsState extends ConsumerState<ProfileActions> {

  @override
  Widget build(BuildContext context) {
 
    return Column(
      children: [
      

        const SizedBox(height: AppSpacing.md),

        SizedBox(
          width: double.infinity,
          child: PrimaryButton(
           // text: tr(context, 'save_to_collection'),
           text: 'Continue',
            onPressed: () {
              context.push<File>(RoutePaths.myCollection);
              
            },
          ),
        ),
      ],
    );
  }
}


//belwo is for document================================================================================

// import 'dart:io';

// import 'package:flowchat/core/models/media/media_pick_option.dart';
// import 'package:flowchat/core/services/media/media_service.dart';
// import 'package:flowchat/core/storage/app_storage_exception.dart';
// import 'package:flowchat/core/storage/app_storage_service.dart';
// import 'package:flowchat/core/storage/app_storage_type.dart';
// import 'package:flowchat/core/utils/tr.dart';
// import 'package:flowchat/core/widgets/buttons/primary_button.dart';
// import 'package:flowchat/routes/route_paths.dart';
// import 'package:flowchat/theme/base/app_spacing.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:image_picker/image_picker.dart';

// class ProfileActions extends ConsumerStatefulWidget {
//   const ProfileActions({super.key});

//   @override
//   ConsumerState<ProfileActions> createState() => _ProfileActionsState();
// }

// class _ProfileActionsState extends ConsumerState<ProfileActions> {
//   File? _selectedFile;
//   bool _isSaving = false;

//   Future<void> _pickDocument() async {
//     final mediaService = MediaService(ImagePicker());

//     final file = await mediaService.pickFromFileSystem(
//       type: MediaPickType.document,
//     );

//     if (file == null || !mounted) return;

//     setState(() {
//       _selectedFile = file;
//     });

//     debugPrint('Selected document: ${file.path}');
//   }

//   Future<void> _saveToCollection() async {
//     final file = _selectedFile;

//     if (file == null) {
//       return;
//     }

//     setState(() {
//       _isSaving = true;
//     });

//     try {
//       final fileName = file.uri.pathSegments.last;

//       final storageService = AppStorageService();

//       await storageService.initialize();

//       await storageService.saveFile(
//         sourceFile: file,
//         type: AppStorageType.documents,
//         fileName: fileName,
//       );

//       if (!mounted) return;

//       setState(() {
//         _isSaving = false;
//       });

//       await context.push<File>(
//         RoutePaths.myCollection,
//       );
//     } on AppStorageLimitException catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _isSaving = false;
//       });

//       debugPrint('Storage limit: ${e.message}');
//     } catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _isSaving = false;
//       });

//       debugPrint('Unable to save document: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final hasDocument = _selectedFile != null;

//     return Column(
//       children: [
//         SizedBox(
//           width: double.infinity,
//           child: PrimaryButton(
//             text: hasDocument
//                 ? tr(context, 'document_selected')
//                 : tr(context, 'pick_document'),
//             onPressed: _isSaving ? null : _pickDocument,
//           ),
//         ),

//         const SizedBox(height: AppSpacing.md),

//         SizedBox(
//           width: double.infinity,
//           child: PrimaryButton(
//             text: _isSaving
//                 ? tr(context, 'saving')
//                 : tr(context, 'save_to_collection'),
//             onPressed: _isSaving ? null : _saveToCollection,
//           ),
//         ),
//       ],
//     );
//   }
// }