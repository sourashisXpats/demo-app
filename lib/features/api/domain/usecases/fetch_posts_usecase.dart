import 'package:flutter_demo/features/api/domain/entities/post_entity.dart';
import 'package:flutter_demo/features/api/domain/repositories/posts_repository.dart';

class FetchPostsUsecase {
  final PostsRepository repo;

  FetchPostsUsecase(this.repo);

  Future<List<PostEntity>> call() async {
    return await repo.fetchPosts();
  }
}