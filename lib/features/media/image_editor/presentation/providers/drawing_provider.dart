import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final drawingViewModelProvider =
    NotifierProvider.autoDispose<DrawingViewModel, DrawingState>(
  DrawingViewModel.new,
);