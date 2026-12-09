import 'package:core/core.dart';
import 'package:injectable/injectable.dart';

import '../../../domains/entities/{{name.snakeCase()}}/{{name.snakeCase()}}_entities.dart';
import '../../../domains/repositories/{{name.snakeCase()}}/{{name.snakeCase()}}_repository.dart';
import '../../data_source/remote/{{name.snakeCase()}}/{{name.snakeCase()}}_remote_data_source.dart';
import '../../mapper/{{name.snakeCase()}}/{{name.snakeCase()}}_mapper.dart';

@LazySingleton(as: {{name.pascalCase()}}Repository)
class {{name.pascalCase()}}RepositoryImpl implements {{name.pascalCase()}}Repository {
  const {{name.pascalCase()}}RepositoryImpl(this._remoteDataSource);

  final {{name.pascalCase()}}RemoteDataSource _remoteDataSource;

  @override
  AsyncEither<List<{{name.pascalCase()}}ItemEntity>> getItems() async {
    final result = await _remoteDataSource.getItems();
    return result.map(
      (items) => items.map({{name.pascalCase()}}Mapper.toEntity).toList(),
    );
  }
}
