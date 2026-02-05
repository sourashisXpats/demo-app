import 'package:flutter/material.dart';
import 'package:flutter_animator/flutter_animator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final cntr = StateProvider<int>((ref) {
  return 0;
});

final switchProvider = StateProvider<bool>((ref) {
  return true;
});

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugPrint("build 1 ------------------------");
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text("Home screen"),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeInDown(
                  child: const Text(
                    'You have pushed the button this many times:',
                    style: TextStyle(fontSize: 20),
                    textAlign: TextAlign.center,
                  ),
                ),
                FadeInDown(
                  child: Consumer(builder: (context, ref, child) {
                    final cnt = ref.watch(cntr);
                    debugPrint("build 2 ------------------------");
                    return Text(
                      cnt.toString(),
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    );
                  }),
                ),
                FadeInDown(
                  child: Consumer(builder: (context, ref, child) {
                    debugPrint("build 3 ---------------------");
                    final swtch = ref.watch(switchProvider);
                    return Switch(
                        value: swtch,
                        onChanged: (value) {
                          ref.read(switchProvider.notifier).state = value;
                        });
                  }),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/slider");
                      },
                      child: Text("Go to")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/todo");
                      },
                      child: Text("TODO")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/fav");
                      },
                      child: Text("Fav")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/futures");
                      },
                      child: Text("Futures")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/streams");
                      },
                      child: Text("Streams")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/api");
                      },
                      child: Text("Api call")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/family_provider");
                      },
                      child: Text("Family Provider")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/movies");
                      },
                      child: Text("Movies Now!!")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/services");
                      },
                      child: Text("Services")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/rive");
                      },
                      child: Text("Rive Animation")),
                ),
                const SizedBox(
                  height: 16,
                ),
                FadeInDown(
                  child: ElevatedButton(
                      onPressed: () {
                        context.push("/calling");
                      },
                      child: Text("Calling Screen")),
                ),
                const SizedBox(
                  height: 16,
                ),
              ],
            ).paddingAll(val: 16),
          ),
        ),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              heroTag: "inc",
              onPressed: () {
                ref.read(cntr.notifier).state++;
              },
              tooltip: 'Increment',
              child: const Icon(Icons.add),
            ),
            const SizedBox(
              height: 16,
            ),
            FloatingActionButton(
              heroTag: "dec",
              onPressed: () {
                if (ref.read(cntr.notifier).state > 0) {
                  ref.read(cntr.notifier).state--;
                }
              },
              tooltip: 'Decrement',
              child: const Icon(Icons.remove),
            ),
          ],
        ));
  }
}

extension PaddingExtension on Widget {
  Widget paddingAll({required double val}) {
    return Padding(
      padding: EdgeInsets.all(val),
      child: this,
    );
  }
}
