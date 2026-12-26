import 'package:flowchat/features/media/image_editor/presentation/viewmodel/curve/curve_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/curve/curve_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final curveViewModelProvider =
    NotifierProvider.autoDispose<CurveViewModel, CurveState>(
  CurveViewModel.new,
);