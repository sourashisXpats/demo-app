import 'package:flutter/foundation.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/entities/movie_entity.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/repositories/movie_repository.dart';

class FetchMovieUsecase {
  final MovieRepository repo;

  FetchMovieUsecase(this.repo);

  Future<List<MovieEntity>> call() async {
    debugPrint("usecase ------------- ${repo.fetchMovies()}");
    return await repo.fetchMovies();
  }
}