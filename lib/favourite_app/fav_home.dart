import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/favourite_app/favourite_provider.dart';

class FavHome extends ConsumerWidget {
  const FavHome({super.key});

  @override
  Widget build(BuildContext context ,WidgetRef ref) {
    final favList = ref.watch(favouriteProvider);
    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton(
            onSelected: (value){
              ref.read(favouriteProvider.notifier).favourite(value);

            },
              itemBuilder: (BuildContext context){
              return [
                PopupMenuItem(
                  value: 'All',
                    child: Text('All')),
                PopupMenuItem(
                    value: 'Favourite',
                    child: Text('Favourite')),
              ];
              })
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                border: OutlineInputBorder(),
              ),
              onChanged: (value){
                ref.read(favouriteProvider.notifier).searchList(value);
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: favList.filteredItems.length,
                itemBuilder: (context,index){
                final item = favList.filteredItems[index];
              return ListTile(
                title: Text(item.name),
                trailing: Icon(item.favourite ? Icons.favorite_outlined : Icons.favorite_outline)  ,
              );
            }),
          )
          
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
          onPressed: (){
          ref.read(favouriteProvider.notifier).addItems();
            
          }),
    );
  }
}
