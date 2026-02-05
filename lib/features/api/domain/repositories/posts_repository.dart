
import 'package:flutter_demo/features/api/domain/entities/post_entity.dart';

abstract class PostsRepository {
  Future<List<PostEntity>> fetchPosts();
}