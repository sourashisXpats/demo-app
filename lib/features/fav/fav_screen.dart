import 'package:flutter/material.dart';
import 'package:flutter_demo/features/fav/provider/fav_states.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavScreen extends ConsumerWidget {
  const FavScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favItemList = ref.watch(favProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Fav Screen"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search here..."
                ,border: OutlineInputBorder()
              ),
              onChanged: (val) {
                ref.read(favProvider.notifier).filterList(val);
              },
            ),
        
            Expanded(child: ListView.builder(
              itemCount: favItemList.filteredItem.length,
              itemBuilder: (context, i) {
                final item = favItemList.filteredItem[i];
                return ListTile(
                  title: Text(item.name),
                  trailing: Icon(
                    item.fav? Icons.favorite : Icons.favorite_outline,
                    color: item.fav? Colors.red : Colors.grey,
                    ),
                );
              },
            ))
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){
        ref.read(favProvider.notifier).addItem();
      }, 
      child: const Icon(Icons.add),
      ),
    );
  }
}