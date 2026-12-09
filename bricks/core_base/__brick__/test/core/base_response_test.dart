import 'package:{{project_name.snakeCase()}}/data/data_source/remote/api_response_guard.dart';
import 'package:{{project_name.snakeCase()}}/data/models/response/base_response.dart';
import 'package:{{project_name.snakeCase()}}/data/models/response/sample/sample_response.dart';
import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BaseResponse.fromJson', () {
    test('parses object payload', () {
      final response = SampleItemApiResponse.fromJson(
        <String, dynamic>{
          'success': true,
          'data': <String, dynamic>{
            'id': 'uuid-1',
            'name': 'Marketing User',
            'description': 'Desc',
            'createdAt': '2026-12-09T03:00:00.000Z',
          },
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => SampleItemResponse.fromJson(json! as Map<String, dynamic>),
      );

      expect(response.isSuccess, isTrue);
      expect(response.data?.id, 'uuid-1');
      expect(response.data?.name, 'Marketing User');
      expect(response.timestamp, '2026-12-09T03:00:00.000Z');
    });

    test('parses list payload including empty list', () {
      final response = SampleListApiResponse.fromJson(
        <String, dynamic>{
          'success': true,
          'data': <dynamic>[],
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => (json! as List)
            .map(
              (item) =>
                  SampleItemResponse.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );

      expect(response.isSuccess, isTrue);
      expect(response.data, isEmpty);
    });

    test('parses MessageData and null/false/0/empty string payloads', () {
      final msg = BaseResponse<MessageData>.fromJson(
        <String, dynamic>{
          'success': true,
          'data': <String, dynamic>{'message': 'Đăng xuất thành công'},
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => MessageData.fromJson(json! as Map<String, dynamic>),
      );
      expect(msg.data?.message, 'Đăng xuất thành công');

      final nullResp = SampleApiResponse.fromJson(
        <String, dynamic>{
          'success': true,
          'data': null,
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => json,
      );
      expect(nullResp.isSuccess, isTrue);
      expect(nullResp.data, isNull);

      final falseResp = BaseResponse<bool>.fromJson(
        <String, dynamic>{
          'success': true,
          'data': false,
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => json! as bool,
      );
      expect(falseResp.data, isFalse);

      final zeroResp = BaseResponse<int>.fromJson(
        <String, dynamic>{
          'success': true,
          'data': 0,
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => json! as int,
      );
      expect(zeroResp.data, 0);

      final emptyStrResp = BaseResponse<String>.fromJson(
        <String, dynamic>{
          'success': true,
          'data': '',
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => json! as String,
      );
      expect(emptyStrResp.data, '');
    });

    test('parses PageData and PageMeta including totalPages == 0', () {
      final emptyPage = SamplePageApiResponse.fromJson(
        <String, dynamic>{
          'success': true,
          'data': <String, dynamic>{
            'items': <dynamic>[],
            'meta': <String, dynamic>{
              'page': 1,
              'limit': 20,
              'total': 0,
              'totalPages': 0,
            },
          },
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => PageData<SampleItemResponse>.fromJson(
          json! as Map<String, dynamic>,
          (item) => SampleItemResponse.fromJson(item! as Map<String, dynamic>),
        ),
      );

      expect(emptyPage.data?.items, isEmpty);
      expect(emptyPage.data?.meta.page, 1);
      expect(emptyPage.data?.meta.limit, 20);
      expect(emptyPage.data?.meta.total, 0);
      expect(emptyPage.data?.meta.totalPages, 0);
      expect(emptyPage.data?.meta.hasNextPage, isFalse);
      expect(emptyPage.data?.meta.hasPreviousPage, isFalse);
    });

    test('throws TypeError when success is not a strict boolean', () {
      expect(
        () => SampleApiResponse.fromJson(
          <String, dynamic>{'success': 'true', 'data': null},
          (json) => json,
        ),
        throwsA(isA<TypeError>()),
      );
    });

    test('converts error envelopes (403, 400 validation, 403 object, 500)', () {
      final validation = SampleApiResponse.fromJson(
        <String, dynamic>{
          'success': false,
          'statusCode': 400,
          'error': <String, dynamic>{
            'code': 'BAD_REQUEST',
            'message': 'Validation failed',
            'details': <String>[
              'Email không đúng định dạng',
              'Mật khẩu phải có ít nhất 8 ký tự',
            ],
          },
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => json,
      );
      final validationFailure = validation.toFailure();
      expect(validationFailure.httpStatus, 400);
      expect(validationFailure.code, 'BAD_REQUEST');
      expect(validationFailure.message, 'Validation failed');
      expect(validationFailure.detailMessages, [
        'Email không đúng định dạng',
        'Mật khẩu phải có ít nhất 8 ký tự',
      ]);

      final restricted = SampleApiResponse.fromJson(
        <String, dynamic>{
          'success': false,
          'statusCode': 403,
          'error': <String, dynamic>{
            'code': 'ACCOUNT_ACCESS_RESTRICTED',
            'message': 'Tài khoản bị giới hạn',
            'details': <String, dynamic>{'status': 'SUSPENDED'},
          },
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => json,
      );
      final restrictedFailure = restricted.toFailure();
      expect(restrictedFailure.code, 'ACCOUNT_ACCESS_RESTRICTED');
      expect(restrictedFailure.details, {'status': 'SUSPENDED'});
      expect(restrictedFailure.detailMessages, isEmpty);

      final serverError = SampleApiResponse.fromJson(
        <String, dynamic>{
          'requestId': 'req-uuid-500',
          'success': false,
          'statusCode': 500,
          'error': <String, dynamic>{
            'code': 'INTERNAL_SERVER_ERROR',
            'message': 'Internal server error',
          },
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
        (json) => json,
      );
      final serverFailure = serverError.toFailure();
      expect(serverFailure.httpStatus, 500);
      expect(serverFailure.requestId, 'req-uuid-500');
      expect(serverFailure.code, 'INTERNAL_SERVER_ERROR');
    });
  });

  group('ApiResponseGuard.run & runRequired', () {
    test('run allows null data on success', () async {
      final result = await ApiResponseGuard.run<Object?>(
        () async => const BaseResponse<Object?>(success: true, data: null),
      );
      expect(result.isRight(), isTrue);
    });

    test('runRequired allows false/0/empty but rejects null', () async {
      final falseResult = await ApiResponseGuard.runRequired<bool>(
        () async => const BaseResponse<bool>(success: true, data: false),
      );
      expect(falseResult, right<Failure, bool>(false));

      final zeroResult = await ApiResponseGuard.runRequired<int>(
        () async => const BaseResponse<int>(success: true, data: 0),
      );
      expect(zeroResult, right<Failure, int>(0));

      final nullResult = await ApiResponseGuard.runRequired<String>(
        () async => const BaseResponse<String>(success: true, data: null),
      );
      nullResult.fold(
        (failure) => expect(failure.isInvalidResponse, isTrue),
        (_) => fail('Expected failure for null required data'),
      );
    });

    test('run returns Left when success is false', () async {
      final result = await ApiResponseGuard.run<Object?>(
        () async => const BaseResponse<Object?>(
          success: false,
          statusCode: 403,
          error: ApiErrorDetail(
            code: 'PERMISSION_DENIED',
            message: 'Bạn không có quyền thực hiện thao tác này',
          ),
        ),
      );
      result.fold((failure) {
        expect(failure.code, 'PERMISSION_DENIED');
        expect(failure.httpStatus, 403);
        expect(failure.message, 'Bạn không có quyền thực hiện thao tác này');
      }, (_) => fail('Expected failure'));
    });

    test('run maps invalid JSON envelope TypeError to invalidResponse', () async {
      final result = await ApiResponseGuard.run<Object?>(
        () async => SampleApiResponse.fromJson(
          <String, dynamic>{'success': 'true', 'data': null},
          (json) => json,
        ),
      );
      result.fold(
        (failure) => expect(failure.isInvalidResponse, isTrue),
        (_) => fail('Expected failure'),
      );
    });
  });

  group('ResultUtils.failureFrom DioException', () {
    final requestOptions = RequestOptions(path: '/test');

    test('maps cancel, timeout, and network errors with null httpStatus', () {
      final cancel = ResultUtils.failureFrom(
        DioException(
          requestOptions: requestOptions,
          type: DioExceptionType.cancel,
        ),
      );
      expect(cancel.isCancelled, isTrue);
      expect(cancel.httpStatus, isNull);

      final timeout = ResultUtils.failureFrom(
        DioException(
          requestOptions: requestOptions,
          type: DioExceptionType.receiveTimeout,
        ),
      );
      expect(timeout.isTimeout, isTrue);
      expect(timeout.httpStatus, isNull);

      final network = ResultUtils.failureFrom(
        DioException(
          requestOptions: requestOptions,
          type: DioExceptionType.connectionError,
        ),
      );
      expect(network.isNetworkError, isTrue);
      expect(network.httpStatus, isNull);
    });

    test('extracts BE error envelope, statusCode, requestId, and Retry-After', () {
      final response = Response<dynamic>(
        requestOptions: requestOptions,
        statusCode: 429,
        headers: Headers.fromMap(<String, List<String>>{
          'retry-after': <String>['30'],
        }),
        data: <String, dynamic>{
          'success': false,
          'statusCode': 429,
          'error': <String, dynamic>{
            'code': 'RATE_LIMIT_EXCEEDED',
            'message': 'Quá nhiều yêu cầu',
          },
          'timestamp': '2026-12-09T03:00:00.000Z',
        },
      );

      final failure = ResultUtils.failureFrom(
        DioException(
          requestOptions: requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        ),
      );

      expect(failure.httpStatus, 429);
      expect(failure.code, 'RATE_LIMIT_EXCEEDED');
      expect(failure.message, 'Quá nhiều yêu cầu');
      expect(failure.retryAfterSeconds, 30);
    });

    test('strips HTML gateway body while preserving httpStatus', () {
      final response = Response<dynamic>(
        requestOptions: requestOptions,
        statusCode: 502,
        data: '<html><body><h1>502 Bad Gateway</h1></body></html>',
      );

      final failure = ResultUtils.failureFrom(
        DioException(
          requestOptions: requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        ),
      );

      expect(failure.httpStatus, 502);
      expect(failure.message, isNull);
    });
  });
}
