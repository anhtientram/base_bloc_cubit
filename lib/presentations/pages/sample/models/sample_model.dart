import 'package:core/core.dart';

import '../../../../domains/entities/sample/sample_enums.dart';

class SampleItemModel extends Equatable {
  const SampleItemModel({
    required this.id,
    required this.name,
    this.description,
    this.status = SampleItemStatus.active,
    this.createdAt,
  });

  final String id;
  final String name;
  final String? description;
  final SampleItemStatus status;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, name, description, status, createdAt];
}
