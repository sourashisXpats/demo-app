import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/presentation/providers/movie_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../widgets/movie_shimmer.dart';

class MoviesScreen extends HookConsumerWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesAsync = ref.watch(movieProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Movies Now!!"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(movieProvider.notifier).refresh(),
        child: moviesAsync.when(
          loading: () => const MovieShimmer(
            itemCount: 10,
          ),
          error: (error, stack) {
          log("error ----------------------${error.toString()}");
            return Center(
              child: Text(
              "Error: $error",
              style: const TextStyle(color: Colors.red),
              ),
            );
          },
          data: (movies) {
            return ListView.builder(
              itemCount: movies.length,
              itemBuilder: (ctx, index) {
                final movie = movies[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  child: Column(
                    children: [
                      Image.network(
                        movie.thumbnailUrl,
                        height: 300,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          debugPrint("image error: $error");
                          return Container(
                            height: 300,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.inversePrimary.withAlpha(50),
                              borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))
                            ),
                            child: Center(
                              child: Icon(Icons.image_not_supported),
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          movie.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      )
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
