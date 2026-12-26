import 'dart:io';
import 'package:open_filex/open_filex.dart';

class DocumentOpenerUtils {
  const DocumentOpenerUtils._();

  static Future<bool> open(File file) async {
    if (!await file.exists()) {
      return false;
    }

    final result = await OpenFilex.open(file.path);

    return result.type == ResultType.done;
  }
}