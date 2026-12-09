import 'package:core/core.dart';

import '../../../../domains/entities/{{name.snakeCase()}}/{{name.snakeCase()}}_enums.dart';

class {{name.pascalCase()}}ItemModel extends Equatable {
  const {{name.pascalCase()}}ItemModel({
    required this.id,
    required this.title,
    this.subtitle,
    this.status = {{name.pascalCase()}}ItemStatus.active,
  });

  final String id;
  final String title;
  final String? subtitle;
  final {{name.pascalCase()}}ItemStatus status;

  @override
  List<Object?> get props => [id, title, subtitle, status];
}
