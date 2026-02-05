import 'package:flutter/foundation.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/data/repositories/movie_repo_impl.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/entities/movie_entity.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/usecases/fetch_movie_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'movie_provider.g.dart';

/// -------------- function based ------------------ 

// @riverpod
// Future<List<MovieEntity>> movies (MoviesRef ref) async {
//   final usecase = FetchMovieUsecase(MovieRepoImpl());
//   debugPrint("provider check -------------- $usecase");
//   return await usecase();
// }

/// --------------- class based ---------------------

@riverpod
class Movie extends _$Movie {
  
  @override
  Future<List<MovieEntity>> build() async {
    final usecase = FetchMovieUsecase(MovieRepoImpl());
    debugPrint("provider check -------------- $usecase");
    return await usecase();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async => FetchMovieUsecase(MovieRepoImpl())());
  }

}