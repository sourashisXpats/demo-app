
import 'package:flutter_demo/features/api/data/repositories/posts_repository_impl.dart';
import 'package:flutter_demo/features/api/domain/entities/post_entity.dart';
import 'package:flutter_demo/features/api/domain/usecases/fetch_posts_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'posts_provider.g.dart';

@riverpod
Future<List<PostEntity>> posts (Ref ref) async {
  final usecase = FetchPostsUsecase(PostsRepositoryImpl());
  return await usecase();
} 