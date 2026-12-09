import 'package:json_annotation/json_annotation.dart';

part '{{name.snakeCase()}}_response.g.dart';

@JsonSerializable()
class {{name.pascalCase()}}ItemResponse {
  const {{name.pascalCase()}}ItemResponse({
    required this.id,
    required this.title,
    this.subtitle,
  });

  final String id;
  final String title;
  final String? subtitle;

  factory {{name.pascalCase()}}ItemResponse.fromJson(
    Map<String, dynamic> json,
  ) => _${{name.pascalCase()}}ItemResponseFromJson(json);

  Map<String, dynamic> toJson() => _${{name.pascalCase()}}ItemResponseToJson(this);
}
