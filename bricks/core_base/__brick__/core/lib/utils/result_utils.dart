part of '../core.dart';

/// Shared result helpers for legacy [Result] values and `Either` data flows.
final class ResultUtils {
  const ResultUtils._();

  /// Executes a remote request and converts every failure to [Failure].
  static AsyncEither<T> guardRemote<T>(Future<T> Function() request) async {
    try {
      return right(await request());
    } on Object catch (error) {
      return left(failureFrom(error));
    }
  }

  /// Converts a transport or unexpected exception into the shared [Failure]
  /// type used by repositories and use cases.
  static Failure failureFrom(Object error) {
    if (error is DioException) {
      return _failureFromDio(error);
    }

    if (error is FormatException || error is TypeError) {
      return Failure(
        null,
        localErrorKind: LocalErrorKind.invalidResponse,
        cause: error,
      );
    }

    return Failure(null, cause: error);
  }

  static Failure _failureFromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.cancel:
        return Failure(
          null,
          localErrorKind: LocalErrorKind.cancelled,
          cause: error,
        );
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return Failure(
          null,
          localErrorKind: LocalErrorKind.timeout,
          cause: error,
        );
      case DioExceptionType.connectionError:
        return Failure(
          null,
          localErrorKind: LocalErrorKind.network,
          cause: error,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        final response = error.response;
        if (response == null) {
          return Failure(
            null,
            localErrorKind: LocalErrorKind.network,
            cause: error,
          );
        }

        final httpStatus = response.statusCode;
        final retryAfterSeconds = _parseRetryAfter(response.headers);
        final data = response.data;

        if (data is Map) {
          final map = Map<String, dynamic>.from(data);
          final rawError = map['error'];
          if (rawError is Map) {
            final errorMap = Map<String, dynamic>.from(rawError);
            final bodyStatus = map['statusCode'] is int
                ? map['statusCode'] as int
                : int.tryParse(map['statusCode']?.toString() ?? '');
            final rawDetails = errorMap['details'];
            final message = _resolveMessageFromErrorMap(
              rawMessage: errorMap['message']?.toString(),
              rawDetails: rawDetails,
            );
            final codeText = errorMap['code']?.toString().trim();
            return Failure(
              message,
              code: codeText == null || codeText.isEmpty ? null : codeText,
              httpStatus: httpStatus ?? bodyStatus,
              details: rawDetails,
              requestId: map['requestId']?.toString(),
              retryAfterSeconds: retryAfterSeconds,
              cause: error,
            );
          }
        }

        final flatMessage = Result.messageFromDio(error);
        final normalizedMessage = _normalizeNonEmpty(flatMessage);

        return Failure(
          normalizedMessage,
          httpStatus: httpStatus,
          retryAfterSeconds: retryAfterSeconds,
          cause: error,
        );
    }
  }

  static String? _resolveMessageFromErrorMap({
    required String? rawMessage,
    required Object? rawDetails,
  }) {
    final normalized = _normalizeNonEmpty(rawMessage);
    if (normalized != null) return normalized;
    if (rawDetails is List) {
      final joined = rawDetails
          .map((item) => item?.toString().trim() ?? '')
          .where((item) => item.isNotEmpty && item.toLowerCase() != 'null')
          .join(', ');
      if (joined.isNotEmpty) return joined;
    }
    return null;
  }

  static int? _parseRetryAfter(Headers headers) {
    final raw = headers.value('retry-after')?.trim();
    if (raw == null || raw.isEmpty) return null;
    return int.tryParse(raw);
  }

  static String? _normalizeNonEmpty(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null ||
        trimmed.isEmpty ||
        trimmed.toLowerCase() == 'null') {
      return null;
    }
    return trimmed;
  }
}

class Result<T> {
  final T? data;
  final String? error;
  final dynamic errorObject;

  Result({this.data, this.error, this.errorObject});

  Result.success(this.data) : error = null, errorObject = null;

  /// Always stores a non-null [error] so [isError] is true for failure results.
  Result.error(String? message, this.errorObject)
    : data = null,
      error = _normalizeErrorMessage(message);

  bool get isSuccess => error == null;

  bool get isError => error != null;

  /// Non-empty server/user-facing message, or null when absent.
  String? get errorMessage {
    final value = error?.trim();
    if (value == null || value.isEmpty || value.toLowerCase() == 'null') {
      return null;
    }
    return value;
  }

  static String _normalizeErrorMessage(String? message) {
    if (message == null) return '';
    final trimmed = message.trim();
    if (trimmed.isEmpty || trimmed.toLowerCase() == 'null') return '';
    return trimmed;
  }

  static bool _looksLikeHtml(String text) {
    final lower = text.trimLeft().toLowerCase();
    return lower.startsWith('<') ||
        lower.contains('<!doctype') ||
        lower.contains('<html');
  }

  /// Reads API error text from Dio response body.
  /// Supports the BE `{ error: { message, details } }` envelope as well as
  /// legacy flat `message`, `msg`, and `errors` fields without exposing HTML
  /// gateway pages or raw JSON to the UI.
  static String? messageFromDio(DioException e) {
    final data = e.response?.data;

    if (data is String) {
      if (_looksLikeHtml(data)) return null;
      final normalized = _normalizeErrorMessage(data);
      return normalized.isEmpty ? null : normalized;
    }

    if (data is Map) {
      final nestedError = data['error'];
      if (nestedError is Map) {
        final nestedMsg = nestedError['message'];
        if (nestedMsg is String) {
          final normalized = _normalizeErrorMessage(nestedMsg);
          if (normalized.isNotEmpty) return normalized;
        }
        final nestedDetails = nestedError['details'];
        if (nestedDetails is List && nestedDetails.isNotEmpty) {
          final joined = nestedDetails
              .map((item) => item?.toString().trim() ?? '')
              .where((item) => item.isNotEmpty && item.toLowerCase() != 'null')
              .join(', ');
          if (joined.isNotEmpty) return joined;
        }
      }

      final message = data['message'];
      if (message is String) {
        final normalized = _normalizeErrorMessage(message);
        if (normalized.isNotEmpty) return normalized;
      } else if (message is List && message.isNotEmpty) {
        final joined = message
            .map((item) => item?.toString().trim() ?? '')
            .where((item) => item.isNotEmpty && item.toLowerCase() != 'null')
            .join(', ');
        if (joined.isNotEmpty) return joined;
      }

      final errors = data['errors'];
      if (errors is String) {
        final normalized = _normalizeErrorMessage(errors);
        if (normalized.isNotEmpty) return normalized;
      } else if (errors is List && errors.isNotEmpty) {
        final joined = errors
            .map((item) => item?.toString().trim() ?? '')
            .where((item) => item.isNotEmpty && item.toLowerCase() != 'null')
            .join(', ');
        if (joined.isNotEmpty) return joined;
      }

      final msg = data['msg'];
      if (msg is String) {
        final normalized = _normalizeErrorMessage(msg);
        if (normalized.isNotEmpty) return normalized;
      }

      if (nestedError is String) {
        final normalized = _normalizeErrorMessage(nestedError);
        if (normalized.isNotEmpty) return normalized;
      }
    }

    return null;
  }

  static Result<T> guard<T>(T Function() f) {
    try {
      return Result.success(f());
    } catch (e) {
      return Result.error(e.toString(), null);
    }
  }

  static Future<Result<T>> guardAsync<T>(Future<T> Function() f) async {
    try {
      final data = await f();
      return Result.success(data);
    } catch (e) {
      if (e is DioException) {
        final message = messageFromDio(e);
        return Result.error(
          message ?? e.message ?? e.toString(),
          e.response?.data,
        );
      }

      return Result.error(e.toString(), null);
    }
  }

  Future<void> ifSuccess(Function(T? data) f) async {
    await maybeWhen(
      success: (data) async {
        f(data);
      },
    );
  }

  Future<void> ifError(Function(String? error, dynamic errorData) f) async {
    await maybeWhen(
      error: (error, errorData) async {
        f(error, errorData);
      },
    );
  }

  Future<dynamic>? maybeWhen({
    Future Function(T? data)? success,
    Future Function(String? errorMsg, dynamic errorData)? error,
    Null Function()? orElse,
  }) {
    if (isSuccess) {
      return success?.call(data);
    } else if (isError) {
      return error?.call(this.error, errorObject);
    } else {
      return orElse?.call();
    }
  }

  void fold({
    required Future Function(T? data) success,
    required Future Function(String? errorMsg, dynamic errorData) error,
  }) {
    if (isSuccess) {
      success(data);
      return;
    }

    error(this.error, errorObject);
  }
}
