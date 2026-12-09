import 'package:core/core.dart';

import '../../entities/{{name.snakeCase()}}/{{name.snakeCase()}}_entities.dart';

abstract interface class {{name.pascalCase()}}Repository {
  AsyncEither<List<{{name.pascalCase()}}ItemEntity>> getItems();
}
