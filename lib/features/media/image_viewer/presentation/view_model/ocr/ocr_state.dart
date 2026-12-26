import 'package:flowchat/features/media/image_viewer/data/models/ocr_model.dart';

enum OcrStatus {
  initial,
  loading,
  success,
  empty,
  error,
}

class OcrState {
  final OcrStatus status;
  final OcrDocument? document;
  final String? errorMessage;

  const OcrState({
    this.status = OcrStatus.initial,
    this.document,
    this.errorMessage,
  });

  OcrState copyWith({
    OcrStatus? status,
    OcrDocument? document,
    String? errorMessage,
  }) {
    return OcrState(
      status: status ?? this.status,
      document: document ?? this.document,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
