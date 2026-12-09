import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../../entities/{{name.snakeCase()}}/{{name.snakeCase()}}_entities.dart';
import '../../repositories/{{name.snakeCase()}}/{{name.snakeCase()}}_repository.dart';

@lazySingleton
class Get{{name.pascalCase()}}ItemsUseCase {
  const Get{{name.pascalCase()}}ItemsUseCase(this._repository);

  final {{name.pascalCase()}}Repository _repository;

  AsyncEither<List<{{name.pascalCase()}}ItemEntity>> call() =>
      _repository.getItems();
}
