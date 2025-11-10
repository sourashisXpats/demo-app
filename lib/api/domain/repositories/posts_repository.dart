
import 'package:flutter_demo/api/domain/entities/post_entity.dart';

abstract class PostsRepository {
  Future<List<PostEntity>> fetchPosts();
}