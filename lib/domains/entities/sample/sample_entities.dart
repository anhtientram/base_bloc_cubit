import 'package:core/core.dart';

import 'sample_enums.dart';

export 'sample_enums.dart';

class SampleItemEntity extends Equatable {
  const SampleItemEntity({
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

class CreateSampleItemParams {
  const CreateSampleItemParams({required this.name, this.description});

  final String name;
  final String? description;
}
