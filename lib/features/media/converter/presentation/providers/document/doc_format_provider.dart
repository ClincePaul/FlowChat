import 'package:flowchat/features/media/converter/data/data_source/doc_format_local_data_source.dart';
import 'package:flowchat/features/media/converter/data/services/documnet/doc_conversion_service.dart';
import 'package:flowchat/features/media/converter/domain/entity/doc_output_format.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/document/doc_format_state.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/document/doc_format_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final documentFormatLocalDataSourceProvider =
    Provider.autoDispose<DocumentFormatLocalDataSource>(
  (ref) => const DocumentFormatLocalDataSource(),
);

final documentFormatProvider =
    Provider.autoDispose<List<DocumentOutputFormat>>((ref) {
  return ref.watch(documentFormatLocalDataSourceProvider).getFormats();
});

final documentFormatViewModelProvider = NotifierProvider.autoDispose<
    DocumentFormatViewModel, DocumentFormatState>(
  DocumentFormatViewModel.new,
);

final documentConversionServiceProvider =
    Provider.autoDispose<DocumentConversionService>(
  (ref) => const DocumentConversionService(),
);