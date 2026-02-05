import 'package:flutter/material.dart';
import 'package:flutter_demo/features/streams/stream_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StreamScreen extends ConsumerWidget {
  const StreamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugPrint("scaffold build ----------------");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Streams"),
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final provider = ref.watch(streamProvider);
          debugPrint("price build ----------------");
          return Center(
              child: provider.when(
                  data: (price) => Text(
                        price.toStringAsFixed(2),
                        style: TextStyle(fontSize: 36),
                      ),
                  error: (error, stack) => Text(error.toString()),
                  loading: () => const CircularProgressIndicator()));
        },
      ),
    );
  }
}
