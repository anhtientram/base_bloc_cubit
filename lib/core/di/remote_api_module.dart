import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../data/data_source/remote/sample/sample_api.dart';

@module
abstract class RemoteApiModule {
  @lazySingleton
  SampleApi sampleApi(Dio dio) => SampleApi(dio);
}
