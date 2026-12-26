
import 'dart:io';
import 'package:flowchat/core/utils/formatters/file_size_formatter.dart';
import 'package:flowchat/features/media/shared/document_info/model/doc_info_state.dart';
import 'package:flutter/foundation.dart';

class DocumentInfoService {
  final File documentFile;

  DocumentInfoService(this.documentFile);

  String getFileName() {
    return documentFile.path.split(Platform.pathSeparator).last;
  }

  String getFileExtension() {
    final fileName = getFileName();
    final dotIndex = fileName.lastIndexOf('.');

    if (dotIndex == -1 || dotIndex == fileName.length - 1) {
      return 'Unknown';
    }

    return fileName.substring(dotIndex + 1).toUpperCase();
  }

  String _getExtensionLowerCase() {
    return getFileExtension().toLowerCase();
  }

  Future<int> getFileSize() async {
    try {
      return await documentFile.length();
    } catch (e) {
      debugPrint('Failed to get document size: $e');
      return 0;
    }
  }

  String getFormattedFileSize(int bytes) {
    return FileSizeFormatter.format(bytes);
  }

  Future<DateTime?> getModifiedDate() async {
    try {
      return await documentFile.lastModified();
    } catch (e) {
      debugPrint('Failed to get modified date: $e');
      return null;
    }
  }

  Future<DateTime?> getLastAccessedDate() async {
    try {
      return await documentFile.lastAccessed();
    } catch (e) {
      debugPrint('Failed to get accessed date: $e');
      return null;
    }
  }

  String getFileType() {
    switch (_getExtensionLowerCase()) {
      case 'pdf':
        return 'PDF Document';

      case 'doc':
        return 'Word Document';

      case 'docx':
        return 'Word Document';

      case 'xls':
        return 'Excel Spreadsheet';

      case 'xlsx':
        return 'Excel Spreadsheet';

      case 'ppt':
        return 'PowerPoint Presentation';

      case 'pptx':
        return 'PowerPoint Presentation';

      case 'txt':
        return 'Text Document';

      case 'csv':
        return 'CSV Spreadsheet';

      case 'rtf':
        return 'Rich Text Document';

      case 'odt':
        return 'OpenDocument Text';

      case 'ods':
        return 'OpenDocument Spreadsheet';

      case 'odp':
        return 'OpenDocument Presentation';

      case 'md':
        return 'Markdown Document';

      case 'json':
        return 'JSON Document';

      case 'xml':
        return 'XML Document';

      case 'html':
      case 'htm':
        return 'HTML Document';

      default:
        final extension = getFileExtension();

        return extension == 'Unknown'
            ? 'Unknown File'
            : '$extension File';
    }
  }

  String getFileCategory() {
    switch (_getExtensionLowerCase()) {
      case 'pdf':
      case 'doc':
      case 'docx':
      case 'txt':
      case 'rtf':
      case 'odt':
      case 'md':
        return 'Document';

      case 'xls':
      case 'xlsx':
      case 'csv':
      case 'ods':
        return 'Spreadsheet';

      case 'ppt':
      case 'pptx':
      case 'odp':
        return 'Presentation';

      case 'json':
      case 'xml':
      case 'html':
      case 'htm':
        return 'Text / Data';

      default:
        return 'File';
    }
  }

  String getMimeType() {
    switch (_getExtensionLowerCase()) {
      case 'pdf':
        return 'application/pdf';

      case 'doc':
        return 'application/msword';

      case 'docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';

      case 'xls':
        return 'application/vnd.ms-excel';

      case 'xlsx':
        return 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

      case 'ppt':
        return 'application/vnd.ms-powerpoint';

      case 'pptx':
        return 'application/vnd.openxmlformats-officedocument.presentationml.presentation';

      case 'txt':
        return 'text/plain';

      case 'csv':
        return 'text/csv';

      case 'rtf':
        return 'application/rtf';

      case 'odt':
        return 'application/vnd.oasis.opendocument.text';

      case 'ods':
        return 'application/vnd.oasis.opendocument.spreadsheet';

      case 'odp':
        return 'application/vnd.oasis.opendocument.presentation';

      case 'md':
        return 'text/markdown';

      case 'json':
        return 'application/json';

      case 'xml':
        return 'application/xml';

      case 'html':
      case 'htm':
        return 'text/html';

      default:
        return 'application/octet-stream';
    }
  }

  String formatDate(DateTime? date) {
    if (date == null) return '-';

    final local = date.toLocal();

    String twoDigits(int value) {
      return value.toString().padLeft(2, '0');
    }

    return '${local.year}-'
        '${twoDigits(local.month)}-'
        '${twoDigits(local.day)} '
        '${twoDigits(local.hour)}:'
        '${twoDigits(local.minute)}';
  }

  // String formatBytes(int bytes) {
  //   if (bytes <= 0) return '0 B';

  //   const units = ['B', 'KB', 'MB', 'GB', 'TB'];

  //   final index = (math.log(bytes) / math.log(1024)).floor();
  //   final unitIndex = index.clamp(0, units.length - 1);

  //   final size = bytes / math.pow(1024, unitIndex);

  //   if (unitIndex == 0) {
  //     return '$bytes ${units[unitIndex]}';
  //   }

  //   return '${size.toStringAsFixed(2)} ${units[unitIndex]}';
  // }

  Future<DocumentInfoData?> loadDocumentInfo() async {
    try {
      if (!await documentFile.exists()) {
        return null;
      }

      final fileSize = await getFileSize();
      final modifiedDate = await getModifiedDate();
      final accessedDate = await getLastAccessedDate();

      return DocumentInfoData(
        fileName: getFileName(),
        fileType: getFileType(),
        extension: getFileExtension(),
        mimeType: getMimeType(),
        fileSize: FileSizeFormatter.format(fileSize),
        fileSizeBytes: fileSize,
        fileCategory: getFileCategory(),
        modifiedDate: formatDate(modifiedDate),
        lastAccessedDate: formatDate(accessedDate),
      );
    } catch (e) {
      debugPrint('Failed to load document information: $e');
      return null;
    }
  }
}
