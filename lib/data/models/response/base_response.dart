import 'package:core/core.dart';
import 'package:json_annotation/json_annotation.dart';

export 'pagination_meta_response.dart';

part 'base_response.g.dart';

/// Error payload returned inside a failed [BaseResponse] envelope.
@JsonSerializable()
class ApiErrorDetail extends Equatable {
  const ApiErrorDetail({
    this.code = '',
    this.message = '',
    this.details,
  });

  @JsonKey(defaultValue: '')
  final String code;
  @JsonKey(defaultValue: '')
  final String message;
  final Object? details;

  factory ApiErrorDetail.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorDetailFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorDetailToJson(this);

  @override
  List<Object?> get props => [code, message, details];
}

/// Standard API envelope:
/// - Success: `{ "success": true, "data": T | null, "timestamp": "..." }`
/// - Failure: `{ "success": false, "statusCode": 4xx/5xx, "error": { ... }, "timestamp": "...", "requestId": "..."? }`
@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> extends Equatable {
  const BaseResponse({
    required this.success,
    this.data,
    this.timestamp,
    this.statusCode,
    this.error,
    this.requestId,
  });

  final bool success;
  final T? data;
  final String? timestamp;
  final int? statusCode;
  final ApiErrorDetail? error;
  final String? requestId;

  bool get isSuccess => success && error == null;
  bool get isFailure => !isSuccess;

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BaseResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$BaseResponseToJson(this, toJsonT);

  /// Converts a failed or malformed [BaseResponse] into a [Failure],
  /// preserving [error.code], [error.message], [error.details], and [requestId].
  Failure toFailure({int? httpStatus}) {
    final detailText = error?.message.trim() ?? '';
    final details = error?.details;
    String? resolvedMessage =
        detailText.isEmpty || detailText.toLowerCase() == 'null'
        ? null
        : detailText;

    if (resolvedMessage == null && details is List) {
      final joined = details
          .map((item) => item?.toString().trim() ?? '')
          .where((item) => item.isNotEmpty && item.toLowerCase() != 'null')
          .join(', ');
      if (joined.isNotEmpty) resolvedMessage = joined;
    }

    final codeText = error?.code.trim();
    return Failure(
      resolvedMessage,
      code: codeText == null || codeText.isEmpty ? null : codeText,
      httpStatus: httpStatus ?? statusCode,
      details: details,
      requestId: requestId,
      localErrorKind: !success && error == null
          ? LocalErrorKind.invalidResponse
          : null,
    );
  }

  @override
  List<Object?> get props => [
    success,
    data,
    timestamp,
    statusCode,
    error,
    requestId,
  ];
}

/// Action message payload `{ "message": "..." }` inside `BaseResponse.data`.
@JsonSerializable()
class MessageData extends Equatable {
  const MessageData({required this.message});

  @JsonKey(defaultValue: '')
  final String message;

  factory MessageData.fromJson(Map<String, dynamic> json) =>
      _$MessageDataFromJson(json);

  Map<String, dynamic> toJson() => _$MessageDataToJson(this);

  @override
  List<Object?> get props => [message];
}
