import 'package:flowchat/features/media/converter/presentation/view_models/media_info_state.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/media_info_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mediaInfoViewModelProvider =
    NotifierProvider.autoDispose<MediaInfoViewModel, MediaInfoState>(
  MediaInfoViewModel.new,
);