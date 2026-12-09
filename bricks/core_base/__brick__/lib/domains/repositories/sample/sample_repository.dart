import 'package:core/core.dart';

import '../../entities/sample/sample_entities.dart';

abstract interface class SampleRepository {
  AsyncEither<List<SampleItemEntity>> getItems();

  AsyncEither<SampleItemEntity> createItem(CreateSampleItemParams params);
}
