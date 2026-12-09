/// Client-side transport/contract error categories when no valid BE error
/// envelope was returned.
enum LocalErrorKind {
  network,
  timeout,
  cancelled,
  invalidResponse,
}

class Failure {
  const Failure(
    this.message, {
    this.code,
    this.httpStatus,
    this.details,
    this.requestId,
    this.retryAfterSeconds,
    this.localErrorKind,
    this.cause,
  });

  final String? message;
  final String? code;
  final int? httpStatus;
  final Object? details;
  final String? requestId;
  final int? retryAfterSeconds;
  final LocalErrorKind? localErrorKind;
  final Object? cause;

  bool get isCancelled => localErrorKind == LocalErrorKind.cancelled;
  bool get isNetworkError => localErrorKind == LocalErrorKind.network;
  bool get isTimeout => localErrorKind == LocalErrorKind.timeout;
  bool get isInvalidResponse =>
      localErrorKind == LocalErrorKind.invalidResponse;

  /// Validation error messages when [details] is a JSON array of strings/items.
  List<String> get detailMessages {
    final raw = details;
    if (raw is! List) return const [];
    return raw
        .map((item) => item?.toString().trim() ?? '')
        .where((item) => item.isNotEmpty && item.toLowerCase() != 'null')
        .toList(growable: false);
  }

  @override
  String toString() => message ?? code ?? 'Failure';
}
