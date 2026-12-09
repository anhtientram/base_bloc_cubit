import 'package:core/core.dart';

import '../../models/response/base_response.dart';

/// Executes Retrofit endpoints wrapped in [BaseResponse<T>] and maps transport,
/// envelope, and BE errors into [Either<Failure, ...>].
final class ApiResponseGuard {
  const ApiResponseGuard._();

  /// Validates the envelope and returns nullable `data`.
  /// Values `null`, `false`, `0`, `""`, and `[]` are all treated as valid success.
  static AsyncEither<T?> run<T>(
    Future<BaseResponse<T>> Function() request,
  ) async {
    try {
      final response = await request();
      if (!response.isSuccess) {
        return left(response.toFailure());
      }
      return right(response.data);
    } on Object catch (error) {
      return left(ResultUtils.failureFrom(error));
    }
  }

  /// Same as [run], but rejects `data == null` with
  /// [LocalErrorKind.invalidResponse] for endpoints that always return payload.
  /// Values like `false`, `0`, `""`, or `[]` remain valid.
  static AsyncEither<T> runRequired<T>(
    Future<BaseResponse<T>> Function() request,
  ) async {
    final result = await run<T>(request);
    return result.fold(
      left,
      (data) => data == null
          ? left(
              const Failure(
                null,
                localErrorKind: LocalErrorKind.invalidResponse,
              ),
            )
          : right(data),
    );
  }
}
