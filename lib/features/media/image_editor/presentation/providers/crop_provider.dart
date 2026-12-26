import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/crop/crop_state.dart';
import '../viewmodel/crop/crop_viewmodel.dart';

final cropViewModelProvider =
    NotifierProvider.autoDispose<CropViewModel, CropState>(
  CropViewModel.new,
);