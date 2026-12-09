part of '../core.dart';

/// Shared normalization helpers for request/response mappers.
final class AppMapperUtils {
  AppMapperUtils._();

  static Map<String, String> stringifyMap(Map<String, dynamic>? value) {
    if (value == null) return const {};
    return {
      for (final entry in value.entries)
        if (entry.value != null) entry.key: entry.value.toString(),
    };
  }

  static String? text(String? value) => AppStringUtils.nullIfBlank(value);

  static String? apiDate(DateTime? value) {
    return value == null ? null : AppDateFormatter.toApiDate(value);
  }

  static List<String>? strings(List<String>? values) {
    if (values == null || values.isEmpty) return null;
    return values;
  }

  static List<int>? ints(List<int>? values) {
    if (values == null || values.isEmpty) return null;
    return values;
  }
}
