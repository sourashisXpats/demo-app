import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/entities/movie_entity.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> fetchMovies();
}