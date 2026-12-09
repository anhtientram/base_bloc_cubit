import '../../../domains/entities/{{name.snakeCase()}}/{{name.snakeCase()}}_entities.dart';
import '../../models/response/{{name.snakeCase()}}/{{name.snakeCase()}}_response.dart';

abstract final class {{name.pascalCase()}}Mapper {
  static {{name.pascalCase()}}ItemEntity toEntity(
    {{name.pascalCase()}}ItemResponse response,
  ) {
    return {{name.pascalCase()}}ItemEntity(
      id: response.id,
      title: response.title,
      subtitle: response.subtitle,
      status: {{name.pascalCase()}}ItemStatus.fromRaw(response.status),
    );
  }
}
