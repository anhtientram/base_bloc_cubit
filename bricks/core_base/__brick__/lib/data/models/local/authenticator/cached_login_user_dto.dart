import 'package:json_annotation/json_annotation.dart';

part 'cached_login_user_dto.g.dart';

@JsonSerializable()
class CachedLoginUserDto {
  final String? expires;
  final String? accessToken;
  final String? tokenType;

  const CachedLoginUserDto({this.expires, this.accessToken, this.tokenType});

  factory CachedLoginUserDto.fromJson(Map<String, dynamic> json) =>
      _$CachedLoginUserDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CachedLoginUserDtoToJson(this);
}
