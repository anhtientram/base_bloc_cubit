part of '../core.dart';

abstract class AppFileType {
  // Image
  static const String jpg = 'jpg';
  static const String jpeg = 'jpeg';
  static const String png = 'png';

  // PDF
  static const String pdf = 'pdf';

  // Doc
  static const String doc = 'doc';
  static const String docx = 'docx';

  // Excel
  static const String xls = 'xls';
  static const String xlsx = 'xlsx';
}

class FileUtils {
  final String filePath;

  FileUtils(this.filePath);

  String get fileType {
    final type = filePath.split('.').last.toLowerCase();
    return type;
  }

  String get fileName {
    final name = filePath.split('/').last;
    return name;
  }

  bool get isImage {
    final type = fileType;
    return type == AppFileType.jpg ||
        type == AppFileType.jpeg ||
        type == AppFileType.png;
  }

  bool get isPDF {
    final type = fileType;
    return type == AppFileType.pdf;
  }

  bool get isDoc {
    final type = fileType;
    return type == AppFileType.doc || type == AppFileType.docx;
  }

  bool get isExcel {
    final type = fileType;
    return type == AppFileType.xls || type == AppFileType.xlsx;
  }

  static String getFileType(String fileName) {
    return ".${fileName.split('.').last}".toUpperCase();
  }
}
