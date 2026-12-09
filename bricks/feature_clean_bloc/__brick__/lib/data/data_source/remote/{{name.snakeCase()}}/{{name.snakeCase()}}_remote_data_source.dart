import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../../../models/response/{{name.snakeCase()}}/{{name.snakeCase()}}_response.dart';
import '../api_response_guard.dart';
import '{{name.snakeCase()}}_api.dart';

@lazySingleton
class {{name.pascalCase()}}RemoteDataSource {
  const {{name.pascalCase()}}RemoteDataSource(this._api);

  final {{name.pascalCase()}}Api _api;

  AsyncEither<List<{{name.pascalCase()}}ItemResponse>> getItems() =>
      ApiResponseGuard.runRequired(_api.getItems);
}
