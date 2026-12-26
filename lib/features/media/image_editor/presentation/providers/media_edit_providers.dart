import 'package:flowchat/features/media/image_editor/data/datasources/curve/edit_curve_presets_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/data/datasources/crop/edit_crop_presets_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/data/datasources/edit_looks_presets_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/data/datasources/edit_tools_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/data/repositories/editor_repository_impl.dart';
import 'package:flowchat/features/media/image_editor/domain/repositories/editor_repository.dart';
import 'package:flowchat/features/media/image_editor/domain/usecases/edit_presets_usecase.dart';
import 'package:flowchat/features/media/image_editor/domain/usecases/edit_tools_usecase.dart';
import 'package:flowchat/features/media/image_editor/domain/usecases/edit_crop_usecase.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/edit/edit_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/edit/edit_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// =========================
/// DATA SOURCES
/// =========================

final editPresetsLocalDataSourceProvider =
    Provider.autoDispose<EditPresetsLocalDataSource>(
  (ref) {
    return const EditPresetsLocalDataSource();
  },
);

final editToolsLocalDataSourceProvider =
    Provider.autoDispose<EditToolsLocalDataSource>(
  (ref) {
    return  EditToolsLocalDataSource();
  },
);

final curvePresetsLocalDataSourceProvider =
    Provider.autoDispose<CurvePresetsLocalDataSource>(
  (ref) {
    return const CurvePresetsLocalDataSource();
  },
);

final cropPresetsLocalDataSourceProvider =
    Provider.autoDispose<CropPresetsLocalDataSource>(
  (ref) {
    return const CropPresetsLocalDataSource();
  },
);

/// =========================
/// REPOSITORY
/// =========================

final mediaEditorRepositoryProvider =
    Provider.autoDispose<MediaEditorRepository>(
  (ref) {
    return MediaEditorRepositoryImpl(
      ref.read(editPresetsLocalDataSourceProvider),
      ref.read(editToolsLocalDataSourceProvider),
      ref.read(curvePresetsLocalDataSourceProvider),
      ref.read(cropPresetsLocalDataSourceProvider),
    );
  },
);

/// =========================
/// USECASES
/// =========================

final getEditPresetsUseCaseProvider =
    Provider.autoDispose<GetEditPresetsUseCase>(
  (ref) {
    return GetEditPresetsUseCase(
      ref.read(mediaEditorRepositoryProvider),
    );
  },
);

final getEditToolsUseCaseProvider =
    Provider.autoDispose<GetEditToolsUseCase>(
  (ref) {
    return GetEditToolsUseCase(
      ref.read(mediaEditorRepositoryProvider),
    );
  },
);

final getCropPresetsUseCaseProvider =
    Provider.autoDispose<GetCropPresetsUseCase>(
  (ref) {
    return GetCropPresetsUseCase(
      ref.read(mediaEditorRepositoryProvider),
    );
  },
);

/// =========================
/// VIEWMODEL
/// =========================
final editViewModelProvider =
    NotifierProvider.autoDispose<EditViewModel, EditState>(
  EditViewModel.new,
);

