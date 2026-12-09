import 'package:json_annotation/json_annotation.dart';

part 'saved_credentials_dto.g.dart';

@JsonSerializable()
class SavedCredentialsDto {
  final bool rememberMe;
  final String username;
  final String? password;

  const SavedCredentialsDto({
    required this.rememberMe,
    required this.username,
    this.password,
  });

  factory SavedCredentialsDto.fromJson(Map<String, dynamic> json) =>
      _$SavedCredentialsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SavedCredentialsDtoToJson(this);
}
