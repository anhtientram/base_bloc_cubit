import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../models/request/sample/sample_request.dart';
import '../../../models/response/base_response.dart';
import '../../../models/response/sample/sample_response.dart';
import '../api_endpoints.dart';

part 'sample_api.g.dart';

@RestApi()
abstract class SampleApi {
  factory SampleApi(Dio dio, {String? baseUrl}) = _SampleApi;

  @GET(ApiEndpoints.sampleItems)
  Future<SampleListApiResponse> getItems();

  @POST(ApiEndpoints.sampleItems)
  Future<SampleItemApiResponse> createItem(
    @Body() CreateSampleItemRequest request,
  );
}
