
import 'package:flutter_demo/features/riverpod_adv/core/network/dio_client.dart';
import 'package:flutter_demo/features/api/data/network/posts_api.dart';
import 'package:flutter_demo/features/api/data/models/dummy_data_model.dart';
import 'package:flutter_demo/features/api/domain/entities/post_entity.dart';
import 'package:flutter_demo/features/api/domain/repositories/posts_repository.dart';

class PostsRepositoryImpl implements PostsRepository {

  final PostsApi _api = PostsApi(dio);

  @override
  Future<List<PostEntity>> fetchPosts() async {
    final response = await _api.getPosts();
    return response.map((e) => e.toEntity()).toList();
  }
}