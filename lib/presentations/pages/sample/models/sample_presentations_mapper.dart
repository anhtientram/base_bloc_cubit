import '../../../../domains/entities/sample/sample_entities.dart';
import 'sample_model.dart';

abstract final class SamplePresentationsMapper {
  static SampleItemModel toItemModel(SampleItemEntity entity) {
    return SampleItemModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      status: entity.status,
      createdAt: entity.createdAt,
    );
  }
}
