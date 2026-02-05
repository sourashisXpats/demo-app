import 'package:dio/dio.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/data/models/movie_model.dart';
import 'package:retrofit/retrofit.dart';

part 'movie_api.g.dart';

@RestApi()
abstract class MovieApi {
  factory MovieApi(Dio dio, {String baseUrl}) = _MovieApi;

  @GET("/photos")
  Future<List<MovieModel>> getMovies();
} 