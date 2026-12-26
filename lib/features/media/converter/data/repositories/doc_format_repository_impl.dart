import 'package:flowchat/features/media/converter/data/data_source/doc_format_local_data_source.dart';
import 'package:flowchat/features/media/converter/domain/entity/doc_output_format.dart';
import 'package:flowchat/features/media/converter/domain/repositories/doc_format_repository.dart';

class DocumentFormatRepositoryImpl implements DocumentFormatRepository {
  final DocumentFormatLocalDataSource localDataSource;

  const DocumentFormatRepositoryImpl({required this.localDataSource});

  @override
  List<DocumentOutputFormat> getFormats() => localDataSource.getFormats();
}