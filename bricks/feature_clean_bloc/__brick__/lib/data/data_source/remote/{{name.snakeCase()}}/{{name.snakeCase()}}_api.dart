import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../models/response/base_response.dart';
import '../../../models/response/{{name.snakeCase()}}/{{name.snakeCase()}}_response.dart';

part '{{name.snakeCase()}}_api.g.dart';

@RestApi()
abstract class {{name.pascalCase()}}Api {
  factory {{name.pascalCase()}}Api(Dio dio, {String? baseUrl}) =
      _{{name.pascalCase()}}Api;

  @GET('/{{name.paramCase()}}')
  Future<{{name.pascalCase()}}ListApiResponse> getItems();
}
