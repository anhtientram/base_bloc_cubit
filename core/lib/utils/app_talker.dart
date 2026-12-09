part of '../core.dart';

/// Masks sensitive authentication headers before writing request logs.
Map<String, dynamic> maskSensitiveHeaders(Map<String, dynamic> headers) {
  return headers.map((key, value) {
    if (key.toLowerCase() == 'authorization') {
      return MapEntry(key, '*****');
    }
    return MapEntry(key, value);
  });
}

/// Compact `dart:developer` observer for Cubit/Bloc transitions and errors.
final class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  static String _compactState(Object? state) {
    final text = '$state';
    if (text.length <= 240) return text;
    return '${text.substring(0, 240)}... [truncated]';
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    Log.i(
      '[Bloc] ${bloc.runtimeType}: '
      '${_compactState(change.currentState)} -> ${_compactState(change.nextState)}',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    Log.e('[Bloc Error] ${bloc.runtimeType}: $error');
  }
}

/// Shared debug logging setup using `dart:developer` ANSI logs (`Log.i`/`w`/`e`).
///
/// Controlled by [kDebugMode] so any debug run (`local`, `dev`, or `prod`)
/// prints green developer logs while release builds disable them completely.
abstract final class AppDebugLogger {
  static void init() {
    EquatableConfig.stringify = kDebugMode;
  }
}

/// Safe retry evaluator for network requests.
///
/// Only idempotent read methods (`GET`, `HEAD`, `OPTIONS`) are eligible for
/// automatic retry on transient network or gateway errors. Mutating requests
/// (`POST`, `PUT`, `PATCH`, `DELETE`) are never retried automatically.
abstract final class AppRetryPolicy {
  static const Set<String> _idempotentMethods = {'GET', 'HEAD', 'OPTIONS'};

  static const Set<DioExceptionType> _transientErrorTypes = {
    DioExceptionType.connectionTimeout,
    DioExceptionType.sendTimeout,
    DioExceptionType.receiveTimeout,
    DioExceptionType.connectionError,
  };

  static const Set<int> _retryableStatusCodes = {502, 503, 504};

  static FutureOr<bool> shouldRetry(DioException error, int attempt) {
    final method = error.requestOptions.method.toUpperCase();
    if (!_idempotentMethods.contains(method)) {
      return false;
    }
    if (error.type == DioExceptionType.cancel) {
      return false;
    }
    if (_transientErrorTypes.contains(error.type)) {
      return true;
    }
    if (error.type == DioExceptionType.badResponse) {
      return _retryableStatusCodes.contains(error.response?.statusCode);
    }
    return false;
  }
}
