import 'package:json_annotation/json_annotation.dart';

part 'cached_auth_user_dto.g.dart';

@JsonSerializable()
class CachedAuthUserDto {
  final int? id;
  final String? email;
  final String? phone;
  @JsonKey(name: 'fullname')
  final String? fullName;
  final List<String>? roles;
  final List<String>? permissions;

  const CachedAuthUserDto({
    this.id,
    this.email,
    this.phone,
    this.fullName,
    this.roles,
    this.permissions,
  });

  factory CachedAuthUserDto.fromJson(Map<String, dynamic> json) =>
      _$CachedAuthUserDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CachedAuthUserDtoToJson(this);
}
