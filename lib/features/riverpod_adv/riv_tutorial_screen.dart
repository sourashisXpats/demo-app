import 'package:flutter/material.dart';
import 'package:flutter_demo/features/riverpod_adv/family_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RivTutorialScreen extends ConsumerWidget {
  const RivTutorialScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final Map<String, dynamic> mpp = {
      "id" : 10,
    };

   
    debugPrint("scaffold build --------------------");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Family Provider"),
      ),
      body: Center(
        child: Consumer(
          builder: (ctx, ref, child) { 
             final result = ref.watch(multiProvider(mpp));
            debugPrint("only text -----------------");
            return Text(result.toString(), style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold
          ),);},
        ),
      ),
    );
  }
}