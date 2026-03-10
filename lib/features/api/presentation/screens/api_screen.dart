import 'package:flutter/material.dart';
import 'package:flutter_demo/features/api/presentation/provider/posts_provider.dart';
import 'package:flutter_demo/utils/flutter_animator_compat.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ApiScreen extends HookConsumerWidget {
  const ApiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugPrint("api build method called ---------------------");

    final isListView = useState(true);
    final postAsync = ref.watch(postsProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Posts"),
        actions: [
          IconButton(
              icon: Icon(isListView.value ? Icons.grid_view : Icons.list),
              onPressed: () => isListView.value = !isListView.value)
        ],
      ),
      body: postAsync.when(
        data: (posts) => RefreshIndicator(
          onRefresh: () async {
            await ref.refresh(postsProvider.future);
          },
          child: isListView.value
              ? ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (ctx, i) {
                    final post = posts[i];
                    return FadeInUp(
                      preferences: AnimationPreferences(
                          duration: Duration(seconds: 300)),
                      child: ListTile(
                        title: Text(post.title.toUpperCase(),
                            style: Theme.of(context).textTheme.titleMedium),
                        subtitle: Text(post.body),
                      ),
                    );
                  },
                )
              : GridView.builder(
                  itemCount: posts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                  ),
                  itemBuilder: (ctx, i) {
                    final post = posts[i];
                    return ListTile(
                      title: Text(post.title),
                      subtitle: Text(post.body),
                    );
                  },
                ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text(err.toString())),
      ),
    );
  }
}
