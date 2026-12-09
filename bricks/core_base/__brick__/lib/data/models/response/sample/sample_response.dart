import 'package:json_annotation/json_annotation.dart';

import '../base_response.dart';

part 'sample_response.g.dart';

typedef SampleApiResponse = BaseResponse<Object?>;
typedef SampleItemApiResponse = BaseResponse<SampleItemResponse>;
typedef SampleListApiResponse = BaseResponse<List<SampleItemResponse>>;
typedef SamplePageApiResponse = BaseResponse<PageData<SampleItemResponse>>;

@JsonSerializable()
class SampleItemResponse {
  const SampleItemResponse({
    required this.id,
    required this.name,
    this.description,
    this.status,
    this.createdAt,
  });

  final String id;
  final String name;
  final String? description;
  final String? status;
  final DateTime? createdAt;

  factory SampleItemResponse.fromJson(Map<String, dynamic> json) =>
      _$SampleItemResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SampleItemResponseToJson(this);
}
