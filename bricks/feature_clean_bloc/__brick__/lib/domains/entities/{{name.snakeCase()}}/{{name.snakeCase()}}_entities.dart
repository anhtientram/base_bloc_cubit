import 'package:core/core.dart';

import '{{name.snakeCase()}}_enums.dart';

export '{{name.snakeCase()}}_enums.dart';

class {{name.pascalCase()}}ItemEntity extends Equatable {
  const {{name.pascalCase()}}ItemEntity({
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
