import 'package:flutter/material.dart';
import 'package:flutter_demo/features/future/future_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FutureScreen extends ConsumerWidget {
  const FutureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(futureProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Futures"),
      ),
      body: Center(
        child: provider.when(
          skipLoadingOnRefresh: false,
          data: (val) => ListView.builder(
            itemCount: val.length,
            itemBuilder: (context, i) => Text(val[i].toString())), 
          error: (e, stack) => Text(e.toString()), 
          loading:() => const CircularProgressIndicator(),
          ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        ref.invalidate(futureProvider);
      },
      child: Icon(Icons.refresh),
      ),
    );
  }
}