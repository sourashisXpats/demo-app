import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/entities/movie_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie_model.freezed.dart';
part 'movie_model.g.dart';

@freezed
abstract class MovieModel with _$MovieModel {
    const factory MovieModel({
        @JsonKey(name: "albumId")
        int? albumId,
        @JsonKey(name: "id")
        int? id,
        @JsonKey(name: "title")
        String? title,
        @JsonKey(name: "url")
        String? url,
        @JsonKey(name: "thumbnailUrl")
        String? thumbnailUrl,
    }) = _MovieModel;

    factory MovieModel.fromJson(Map<String, dynamic> json) => _$MovieModelFromJson(json);
}

extension MovieModelMapper on MovieModel {
  MovieEntity toEntity() => MovieEntity(
    id: id ?? 0, 
    albumId: albumId ?? 0, 
    title: title ?? "", 
    url: url ?? "", 
    thumbnailUrl: thumbnailUrl ?? "",
    );
}
