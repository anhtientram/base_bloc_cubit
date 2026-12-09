// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSampleItemRequest _$CreateSampleItemRequestFromJson(
  Map<String, dynamic> json,
) => CreateSampleItemRequest(
  name: json['name'] as String,
  description: json['description'] as String?,
);

Map<String, dynamic> _$CreateSampleItemRequestToJson(
  CreateSampleItemRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
};
