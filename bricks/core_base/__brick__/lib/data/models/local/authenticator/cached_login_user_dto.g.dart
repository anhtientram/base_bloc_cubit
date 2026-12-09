// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_login_user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CachedLoginUserDto _$CachedLoginUserDtoFromJson(Map<String, dynamic> json) =>
    CachedLoginUserDto(
      expires: json['expires'] as String?,
      accessToken: json['accessToken'] as String?,
      tokenType: json['tokenType'] as String?,
    );

Map<String, dynamic> _$CachedLoginUserDtoToJson(CachedLoginUserDto instance) =>
    <String, dynamic>{
      'expires': instance.expires,
      'accessToken': instance.accessToken,
      'tokenType': instance.tokenType,
    };
