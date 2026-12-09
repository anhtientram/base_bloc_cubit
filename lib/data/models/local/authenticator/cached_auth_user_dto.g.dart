// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_auth_user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CachedAuthUserDto _$CachedAuthUserDtoFromJson(Map<String, dynamic> json) =>
    CachedAuthUserDto(
      id: (json['id'] as num?)?.toInt(),
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      fullName: json['fullname'] as String?,
      roles: (json['roles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$CachedAuthUserDtoToJson(CachedAuthUserDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'phone': instance.phone,
      'fullname': instance.fullName,
      'roles': instance.roles,
      'permissions': instance.permissions,
    };
