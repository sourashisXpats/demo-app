// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dummy_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DummyDataModel _$DummyDataModelFromJson(Map<String, dynamic> json) =>
    _DummyDataModel(
      userId: (json['user_id'] as num?)?.toInt(),
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      body: json['body'] as String?,
    );

Map<String, dynamic> _$DummyDataModelToJson(_DummyDataModel instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
    };
