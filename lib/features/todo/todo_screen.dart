import 'package:flutter/material.dart';
import 'package:flutter_demo/features/todo/item_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TodoScreen extends ConsumerWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(itemProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("TODO screen"),
      ),
      body: ListView.builder(
        itemCount: item.length,
        itemBuilder: (context, index) {
        final itemDetail = item[index];
        debugPrint("item id ------------------- ${itemDetail.id}");
        return ListTile(
          title: Text(itemDetail.name),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(onPressed: (){
                ref.read(itemProvider.notifier).updateItem(itemDetail.id, "Updated Item");
              }, icon: Icon(Icons.edit)),
              IconButton(onPressed: (){
                ref.read(itemProvider.notifier).deleteItem(itemDetail.id);
              }, icon: Icon(Icons.delete)),
               
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
        ref.read(itemProvider.notifier).addItem("New Item");
      },
      child: Icon(Icons.add),
      ),
    );
  }
}