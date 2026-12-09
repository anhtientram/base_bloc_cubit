import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../../entities/sample/sample_entities.dart';
import '../../repositories/sample/sample_repository.dart';

@lazySingleton
class CreateSampleItemUseCase {
  const CreateSampleItemUseCase(this._repository);

  final SampleRepository _repository;

  AsyncEither<SampleItemEntity> call(CreateSampleItemParams params) {
    return _repository.createItem(params);
  }
}
