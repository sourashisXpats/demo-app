import 'package:flutter_demo/features/api/domain/entities/post_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dummy_data_model.freezed.dart';
part 'dummy_data_model.g.dart';

@freezed
abstract class DummyDataModel with _$DummyDataModel {
  const factory DummyDataModel({
    @JsonKey(name: "user_id") int? userId,
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "title") String? title,
    @JsonKey(name: "body") String? body,
  }) = _DummyDataModel;

  factory DummyDataModel.fromJson(Map<String, dynamic> json) =>
      _$DummyDataModelFromJson(json);
}

extension DummyDataModelMapper on DummyDataModel {
  PostEntity toEntity() => PostEntity(
    id: id ?? 0, 
    userId: userId ?? 0, 
    title: title ?? "", 
    body: body ?? "",
    );
}
