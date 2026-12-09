import 'dart:async';

/// Coordinates global 401 unauthorized session handling without duplicating
/// concurrent redirects or error snackbars when multiple requests fail at once.
abstract final class UnauthorizedSessionHandler {
  static bool _isHandling = false;
  static Future<void> Function(String? message)? _onUnauthorized;

  static bool get isHandling => _isHandling;

  static void registerHandler(
    Future<void> Function(String? message) handler,
  ) {
    _onUnauthorized = handler;
  }

  static Future<void> handle({String? message}) async {
    if (_isHandling) return;
    _isHandling = true;
    try {
      await _onUnauthorized?.call(message);
    } finally {
      _isHandling = false;
    }
  }

  static void reset() {
    _isHandling = false;
    _onUnauthorized = null;
  }
}
