import 'dart:io';
import 'package:flowchat/features/auth/presentation/view/language_selection_screen.dart';
import 'package:flowchat/features/auth/presentation/view/onboarding_screen.dart';
import 'package:flowchat/features/auth/presentation/view/sign_up_screen.dart';
import 'package:flowchat/features/media/compressor/presentation/view/audio_compressor_screen.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/view/media_converter_home_screen.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view/audio_edit_screen.dart';
import 'package:flowchat/features/media/document_viewer/presentation/view/document_preview.dart';
import 'package:flowchat/features/media/image_editor/presentation/view/image_edit_screen.dart';
import 'package:flowchat/features/media/image_viewer/presentation/model/image_preview_options.dart';
import 'package:flowchat/features/media/image_viewer/presentation/view/img_preview_screen.dart';
import 'package:flowchat/features/media/my_collection/presentation/view/collection_home_screen.dart';
import 'package:flowchat/routes/transitions/fade_through_transition.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/view/splash_screen.dart';
import 'route_paths.dart';

//reason for choosing go router is because Role-based navigation. other methodes it is harder, also it supports deeplinking
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: RoutePaths.splash,

    routes: [
      GoRoute(
        path: RoutePaths.splash,
        pageBuilder: (context, state) =>
            AppFadeThroughTransition.transition(const SplashScreen(), state),
      ),

      GoRoute(
        path: RoutePaths.onboarding,
        pageBuilder: (context, state) => AppFadeThroughTransition.transition(
          const OnboardingScreen(),
          state,
        ),
      ),
      GoRoute(
        path: RoutePaths.languageSelection,
        pageBuilder: (context, state) => AppFadeThroughTransition.transition(
          const LanguageSelectionScreen(),
          state,
        ),
      ),
      GoRoute(
        path: RoutePaths.signup,
        pageBuilder: (context, state) =>
            AppFadeThroughTransition.transition(const SignUpScreen(), state),
      ),


      GoRoute(
        path: RoutePaths.imagePreview,
        pageBuilder: (context, state) {
          final args =
              state.extra
                  as ({
                    File file,
                    String? name,
                    bool setProfileImage,
                    bool isFromOthersProfile,
                    bool showReplyBar,
                    bool? isfromCollectionScreen,
                    ImagePreviewOptions? hideOptionsList,
                  });
          return AppFadeThroughTransition.transition(
            ImagePreviewScreen(
              imageFile: args.file,
              name: args.name,
              isFromOthersProfile: args.isFromOthersProfile,
              setProfileImage: args.setProfileImage,
              showReplyBar: args.showReplyBar,
              isfromCollectionScreen: args.isfromCollectionScreen,
              hideOptionsList: args.hideOptionsList,
            ),
            state,
          );
        },
      ),
      GoRoute(
        path: RoutePaths.imageEdit,
        pageBuilder: (context, state) {
          final args = state.extra as ({File file, String? name});
          return AppFadeThroughTransition.transition(
            ImageEditScreen(imageFile: args.file, name: args.name),
            state,
          );
        },
      ),

      //my collection section---------------------------------------------------------------------//
      GoRoute(
        path: RoutePaths.myCollection,
        pageBuilder: (context, state) => AppFadeThroughTransition.transition(
          const CollectionHomeScreen(initalIndex: 0),
          state,
        ),
      ),
      GoRoute(
        path: RoutePaths.collectionImages,
        pageBuilder: (context, state) => AppFadeThroughTransition.transition(
          const CollectionHomeScreen(initalIndex: 1),
          state,
        ),
      ),
      GoRoute(
        path: RoutePaths.collectionDocuments,
        pageBuilder: (context, state) => AppFadeThroughTransition.transition(
          const CollectionHomeScreen(initalIndex: 2),
          state,
        ),
      ),
      GoRoute(
        path: RoutePaths.collectionAudio,
        pageBuilder: (context, state) => AppFadeThroughTransition.transition(
          const CollectionHomeScreen(initalIndex: 3),
          state,
        ),
      ),
      GoRoute(
        path: RoutePaths.collectionVideos,
        pageBuilder: (context, state) => AppFadeThroughTransition.transition(
          const CollectionHomeScreen(initalIndex: 4),
          state,
        ),
      ),

      GoRoute(
        path: RoutePaths.audioEdit,
        pageBuilder: (context, state) {
          final args = state.extra as ({String fileName, String filePath});
          return AppFadeThroughTransition.transition(
            AudioEditorScreen(fileName: args.fileName, filePath: args.filePath),
            state,
          );
        },
      ),

       GoRoute(
        path: RoutePaths.docPreview,
        pageBuilder: (context, state) {
          final args = state.extra as ({String fileName, String filePath, bool isFromCollectionScreen});
          return AppFadeThroughTransition.transition(
            DocumentPreview(fileName: args.fileName, filePath: args.filePath, isFromCollection:args.isFromCollectionScreen),
            state,
          );
        },
      ),

      GoRoute(
        path: RoutePaths.compressor,
        pageBuilder: (context, state) {
          final args =
              state.extra
                  as ({
                    String filePath,
                    String fileName,
                    MediaConversionType conversionType,
                  });
          return AppFadeThroughTransition.transition(
            MediaCompressorScreen(
              filePath: args.filePath,
              fileName: args.fileName,
              conversionType: args.conversionType,
            ),
            state,
          );
        },
      ),
      GoRoute(
        path: RoutePaths.converter,
        pageBuilder: (context, state) {
          final args =
              state.extra
                  as ({
                    String filePath,
                    String fileName,
                    MediaConversionType conversionType,
                  });
          return AppFadeThroughTransition.transition(
            MediaConverterScreen(
              filePath: args.filePath,
              fileName: args.fileName,
              conversionType: args.conversionType,
            ),
            state,
          );
        },
      ),
    ],
  );
}
