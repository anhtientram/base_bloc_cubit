import 'package:core/core.dart';

class {{name.pascalCase()}}ItemEntity extends Equatable {
  const {{name.pascalCase()}}ItemEntity({
    required this.id,
    required this.title,
    this.subtitle,
  });

  final String id;
  final String title;
  final String? subtitle;

  @override
  List<Object?> get props => [id, title, subtitle];
}
