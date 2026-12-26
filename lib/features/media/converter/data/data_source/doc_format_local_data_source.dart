import 'package:flowchat/features/media/converter/domain/entity/doc_output_format.dart';
import 'package:flutter/material.dart';

class DocumentFormatLocalDataSource {
  const DocumentFormatLocalDataSource();

  List<DocumentOutputFormat> getFormats() {
    return const [
      DocumentOutputFormat(
        id: 'pdf',
        name: 'PDF',
        extension: '.pdf',
        description: 'doc_pdf_desc',
        icon: Icons.picture_as_pdf_rounded,
        mimeType: 'application/pdf',
      ),
      DocumentOutputFormat(
        id: 'docx',
        name: 'DOCX',
        extension: '.docx',
        description: 'doc_docx_desc',
        icon: Icons.description_rounded,
        mimeType:
            'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
      ),
      DocumentOutputFormat(
        id: 'xlsx',
        name: 'XLSX',
        extension: '.xlsx',
        description: 'doc_xlsx_desc',
        icon: Icons.table_chart_rounded,
        mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      ),
      DocumentOutputFormat(
        id: 'csv',
        name: 'CSV',
        extension: '.csv',
        description: 'doc_csv_desc',
        icon: Icons.grid_on_rounded,
        mimeType: 'text/csv',
      ),
      DocumentOutputFormat(
        id: 'txt',
        name: 'TXT',
        extension: '.txt',
        description: 'doc_txt_desc',
        icon: Icons.text_snippet_rounded,
        mimeType: 'text/plain',
      ),
      DocumentOutputFormat(
        id: 'rtf',
        name: 'RTF',
        extension: '.rtf',
        description: 'doc_rtf_desc',
        icon: Icons.article_rounded,
        mimeType: 'application/rtf',
      ),
    ];
  }
}
