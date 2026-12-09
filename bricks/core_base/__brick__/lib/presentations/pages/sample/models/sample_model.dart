import 'package:core/core.dart';

class SampleItemModel extends Equatable {
  const SampleItemModel({
    required this.id,
    required this.name,
    this.description,
    this.createdAt,
  });

  final String id;
  final String name;
  final String? description;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, name, description, createdAt];
}
