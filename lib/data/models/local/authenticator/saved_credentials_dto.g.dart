// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_credentials_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedCredentialsDto _$SavedCredentialsDtoFromJson(Map<String, dynamic> json) =>
    SavedCredentialsDto(
      rememberMe: json['rememberMe'] as bool,
      username: json['username'] as String,
      password: json['password'] as String?,
    );

Map<String, dynamic> _$SavedCredentialsDtoToJson(
  SavedCredentialsDto instance,
) => <String, dynamic>{
  'rememberMe': instance.rememberMe,
  'username': instance.username,
  'password': instance.password,
};
