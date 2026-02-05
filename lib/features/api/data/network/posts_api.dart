import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/dummy_data_model.dart';

part 'posts_api.g.dart';

@RestApi()
abstract class PostsApi {
  factory PostsApi(Dio dio, {String baseUrl}) = _PostsApi;

  @GET("/posts")
  Future<List<DummyDataModel>> getPosts();
}
