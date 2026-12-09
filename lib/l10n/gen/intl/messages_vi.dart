// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a vi locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'vi';

  static String m0(environment) => "Môi trường API: ${environment}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "apiEnvironment": m0,
        "appName": MessageLookupByLibrary.simpleMessage("Base App"),
        "cancel": MessageLookupByLibrary.simpleMessage("Hủy"),
        "confirm": MessageLookupByLibrary.simpleMessage("Xác nhận"),
        "errorGeneric": MessageLookupByLibrary.simpleMessage(
            "Đã xảy ra lỗi. Vui lòng thử lại."),
        "loading": MessageLookupByLibrary.simpleMessage("Đang tải..."),
        "retry": MessageLookupByLibrary.simpleMessage("Thử lại"),
        "sampleCancel": MessageLookupByLibrary.simpleMessage("Hủy"),
        "sampleCreate": MessageLookupByLibrary.simpleMessage("Tạo mới"),
        "sampleCreateError":
            MessageLookupByLibrary.simpleMessage("Không thể tạo mục mẫu"),
        "sampleCreated":
            MessageLookupByLibrary.simpleMessage("Tạo mục mẫu thành công"),
        "sampleEmpty":
            MessageLookupByLibrary.simpleMessage("Chưa có dữ liệu mẫu"),
        "sampleItemDescription": MessageLookupByLibrary.simpleMessage("Mô tả"),
        "sampleItemDescriptionHint":
            MessageLookupByLibrary.simpleMessage("Nhập mô tả ngắn"),
        "sampleItemName": MessageLookupByLibrary.simpleMessage("Tên mục"),
        "sampleItemNameHint":
            MessageLookupByLibrary.simpleMessage("Nhập tên mục"),
        "sampleItemsTitle":
            MessageLookupByLibrary.simpleMessage("Danh sách mẫu"),
        "sampleLoadError":
            MessageLookupByLibrary.simpleMessage("Không thể tải dữ liệu mẫu"),
        "sampleLoaded":
            MessageLookupByLibrary.simpleMessage("Đã tải dữ liệu mẫu"),
        "sampleModuleDescription": MessageLookupByLibrary.simpleMessage(
            "Mẫu CRUD tối giản để dùng làm chuẩn cho module mới."),
        "sampleModuleHint": MessageLookupByLibrary.simpleMessage(
            "Retrofit + json_serializable + Either left/right"),
        "sampleModuleTitle": MessageLookupByLibrary.simpleMessage("Module mẫu"),
        "sampleRefresh": MessageLookupByLibrary.simpleMessage("Tải lại"),
        "sampleRequired":
            MessageLookupByLibrary.simpleMessage("Vui lòng nhập tên mục"),
        "sampleSave": MessageLookupByLibrary.simpleMessage("Lưu"),
        "save": MessageLookupByLibrary.simpleMessage("Lưu"),
        "snackbarError": MessageLookupByLibrary.simpleMessage("Thất bại"),
        "snackbarSuccess": MessageLookupByLibrary.simpleMessage("Thành công"),
        "snackbarWarning": MessageLookupByLibrary.simpleMessage("Cảnh báo")
      };
}
