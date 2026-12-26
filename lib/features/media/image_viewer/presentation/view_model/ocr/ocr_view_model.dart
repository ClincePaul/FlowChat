import 'dart:io';
import 'package:flowchat/features/media/image_viewer/presentation/view_model/ocr/ocr_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/core/services/ocr/ocr_service.dart';

final ocrViewModelProvider =
    NotifierProvider<OcrViewModel, OcrState>(
  OcrViewModel.new,
);
class OcrViewModel extends Notifier<OcrState> {
  late final OcrService _ocrService;

  @override
  OcrState build() {
    _ocrService = OcrService();

    ref.onDispose(() {
      _ocrService.dispose();
    });

    return const OcrState();
  }

Future<void> extractText(File imageFile) async {
  state = state.copyWith(
    status: OcrStatus.loading,
    document: null,
    errorMessage: null,
  );

  try {
    final document = await _ocrService.extractText(imageFile);

    if (document.isEmpty) {
      state = state.copyWith(
        status: OcrStatus.empty,
        document: document,
      );
      return;
    }

    state = state.copyWith(
      status: OcrStatus.success,
      document: document,
    );
  } catch (e) {
    state = state.copyWith(
      status: OcrStatus.error,
      errorMessage: e.toString(),
    );
  }
}

  void reset() {
    state = const OcrState();
  }
}
