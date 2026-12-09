import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../data/data_source/remote/api_endpoints.dart';
import '../helpers/unauthorized_session_handler.dart';

/// App transport that reads the latest access token for every request.
///
/// The login endpoint stays public, while all other endpoints can reuse the
/// token persisted by the local auth data source.
@LazySingleton(as: AppBaseRepo)
final class AuthenticatedAppBaseRepo extends AppBaseRepo {
  @override
  List<String> get whiteAuthList => const [ApiEndpoints.login];

  @override
  Future<String> get accessToken async {
    final token = await AppSecureStorage.getToken();
    return token?.accessToken?.trim() ?? '';
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (_isUnauthorizedRequest(response.requestOptions) &&
        _hasUnauthorizedCode(response.data)) {
      UnauthorizedSessionHandler.handle(
        message: _responseMessage(response.data),
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException e, ErrorInterceptorHandler handler) {
    final response = e.response;
    if (response?.statusCode == 401 &&
        _isUnauthorizedRequest(e.requestOptions)) {
      UnauthorizedSessionHandler.handle(
        message: _responseMessage(response?.data),
      );
    }
    handler.next(e);
  }

  bool _isUnauthorizedRequest(RequestOptions options) {
    return !options.path.contains(ApiEndpoints.login);
  }

  bool _hasUnauthorizedCode(Object? data) {
    if (data is! Map) return false;
    final statusCode = data['statusCode'];
    if (statusCode == 401 || statusCode?.toString() == '401') return true;
    final code = data['code'];
    if (code == 401 || code?.toString() == '401') return true;
    final nestedError = data['error'];
    if (nestedError is Map) {
      final errorCode = nestedError['code']?.toString().trim().toUpperCase();
      if (errorCode == 'UNAUTHORIZED') return true;
    }
    return false;
  }

  String? _responseMessage(Object? data) {
    if (data is! Map) return null;
    final nestedError = data['error'];
    if (nestedError is Map) {
      final nestedMessage = nestedError['message'];
      if (nestedMessage is String && nestedMessage.trim().isNotEmpty) {
        return nestedMessage.trim();
      }
    }
    for (final key in ['message', 'msg', 'error']) {
      final value = data[key];
      if (value is String && value.trim().isNotEmpty) return value.trim();
    }
    return null;
  }
}
