import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../../../domains/entities/sample/sample_entities.dart';
import '../../../domains/repositories/sample/sample_repository.dart';
import '../../data_source/remote/sample/sample_remote_data_source.dart';
import '../../mapper/sample/sample_mapper.dart';

/// Remote implementation backed by Retrofit + [SampleRemoteDataSource].
///
/// Currently registered as a concrete singleton so `SampleDemoRepository` serves
/// local demo data by default. To switch to the live API, change this
/// annotation to `@LazySingleton(as: SampleRepository)` and remove the binding
/// from `SampleDemoRepository`.
@lazySingleton
class SampleRepositoryImpl implements SampleRepository {
  const SampleRepositoryImpl(this._remoteDataSource);

  final SampleRemoteDataSource _remoteDataSource;

  @override
  AsyncEither<List<SampleItemEntities>> getItems() async {
    final result = await _remoteDataSource.getItems();
    return result.map((items) => items.map(SampleMapper.toEntities).toList());
  }

  @override
  AsyncEither<SampleItemEntities> createItem(
    CreateSampleItemParams params,
  ) async {
    final result = await _remoteDataSource.createItem(
      SampleMapper.toCreateRequest(params),
    );
    return result.map(SampleMapper.toEntities);
  }
}
