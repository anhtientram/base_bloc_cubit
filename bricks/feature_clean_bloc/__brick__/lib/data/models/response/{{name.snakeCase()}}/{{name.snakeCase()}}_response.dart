import 'package:json_annotation/json_annotation.dart';

import '../base_response.dart';

part '{{name.snakeCase()}}_response.g.dart';

typedef {{name.pascalCase()}}ApiResponse = BaseResponse<Object?>;
typedef {{name.pascalCase()}}ItemApiResponse = BaseResponse<{{name.pascalCase()}}ItemResponse>;
typedef {{name.pascalCase()}}ListApiResponse = BaseResponse<List<{{name.pascalCase()}}ItemResponse>>;
typedef {{name.pascalCase()}}PageApiResponse = BaseResponse<PageData<{{name.pascalCase()}}ItemResponse>>;

@JsonSerializable()
class {{name.pascalCase()}}ItemResponse {
  const {{name.pascalCase()}}ItemResponse({
    required this.id,
    required this.title,
    this.subtitle,
    this.status,
  });

  final String id;
  final String title;
  final String? subtitle;
  final String? status;

  factory {{name.pascalCase()}}ItemResponse.fromJson(
    Map<String, dynamic> json,
  ) => _${{name.pascalCase()}}ItemResponseFromJson(json);

  Map<String, dynamic> toJson() => _${{name.pascalCase()}}ItemResponseToJson(this);
}
