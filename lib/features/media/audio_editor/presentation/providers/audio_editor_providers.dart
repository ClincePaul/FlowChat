import 'package:flowchat/features/media/audio_editor/data/datasources/audio_edit_tool_data_source.dart';
import 'package:flowchat/features/media/audio_editor/data/repositories/audio_edit_repository_impl.dart';
import 'package:flowchat/features/media/audio_editor/domain/repositories/audio_editor_repositorie.dart';
import 'package:flowchat/features/media/audio_editor/domain/usecase/audio_edit_tool_usecase.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final audioEditToolsLocalDataSourceProvider =
    Provider<AudioEditToolsLocalDataSource>((ref) {
  return AudioEditToolsLocalDataSource();
});

final audioEditorRepositoryProvider =
    Provider<AudioEditorRepository>((ref) {
  final dataSource = ref.read(
    audioEditToolsLocalDataSourceProvider,
  );

  return AudioEditorRepositoryImpl(dataSource);
});

final getAudioEditToolsUseCaseProvider =
    Provider<GetAudioEditToolsUseCase>((ref) {
  final repository = ref.read(
    audioEditorRepositoryProvider,
  );

  return GetAudioEditToolsUseCase(repository);
});

final audioEditorViewModelProvider =
    NotifierProvider.autoDispose<AudioEditorViewModel, AudioEditorState>(
  AudioEditorViewModel.new,
);
