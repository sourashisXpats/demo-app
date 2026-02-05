import 'package:flutter/foundation.dart';
import 'package:flutter_demo/features/riverpod_adv/core/network/dio_client.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/data/datasources/movie_api.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/data/models/movie_model.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/entities/movie_entity.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/domain/repositories/movie_repository.dart';

class MovieRepoImpl implements MovieRepository{

  final MovieApi _movieApi = MovieApi(dio);

  @override
  Future<List<MovieEntity>> fetchMovies() async {
    final response = await _movieApi.getMovies();
    debugPrint("repo impl-------------------${response.map((e) => e.toEntity()).toList()}");
    return response.map((e) => e.toEntity()).toList();
  }
}