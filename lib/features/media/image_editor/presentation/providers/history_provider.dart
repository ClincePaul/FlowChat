import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final historyViewModelProvider =
    NotifierProvider.autoDispose<HistoryViewModel, HistoryState>(HistoryViewModel.new);
