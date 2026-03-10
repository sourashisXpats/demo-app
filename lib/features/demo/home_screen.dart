import 'package:flutter/material.dart';
import 'package:flutter_demo/utils/flutter_animator_compat.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../extensions/padding_extension.dart';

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
                      onPressed: () async =>
                          await _openAnimationListDialog(context: context),
                      child: Text("Animations")),
                ),

                // --- UIs for testing ---
                const SizedBox(
                  height: 32,
                ),
                FadeInDown(
                    child: ElevatedButton(
                        onPressed: () async => await _openDialog(
                            context: context,
                            title: "Uis",
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: _listOfUIs(context),
                            )),
                        child: Text("UIs")))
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

List<Widget> _listOfUIs(BuildContext context) => <Widget>[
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
      FadeInDown(
          child: ElevatedButton(
              onPressed: () {
                context.push("/projects");
              },
              child: Text("New UIs")))
    ];

Future<void> _openDialog({
  required BuildContext context,
  required String title,
  required Widget content,
}) async =>
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: content,
      ),
    );

Future<void> _openAnimationListDialog({
  required BuildContext context,
}) async =>
    showDialog<void>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Animation List'),
            content: SingleChildScrollView(
              child: Column(
                children: [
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
                  FadeInDown(
                    child: ElevatedButton(
                        onPressed: () {
                          context.push("/hourglass_animation");
                        },
                        child: const Text("Hourglass Loading")),
                  ),
                ],
              ),
            ),
          );
        });
