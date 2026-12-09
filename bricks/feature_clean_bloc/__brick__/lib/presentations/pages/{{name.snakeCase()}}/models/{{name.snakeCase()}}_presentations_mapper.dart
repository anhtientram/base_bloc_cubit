import '../../../../domains/entities/{{name.snakeCase()}}/{{name.snakeCase()}}_entities.dart';
import '{{name.snakeCase()}}_model.dart';

abstract final class {{name.pascalCase()}}PresentationsMapper {
  static {{name.pascalCase()}}ItemModel toItemModel(
    {{name.pascalCase()}}ItemEntity entity,
  ) {
    return {{name.pascalCase()}}ItemModel(
      id: entity.id,
      title: entity.title,
      subtitle: entity.subtitle,
      status: entity.status,
    );
  }
}
