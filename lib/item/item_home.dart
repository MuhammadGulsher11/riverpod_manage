import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/item/item_provider.dart';
import 'package:riverpod_manage/slider_provider.dart';


class ItemHome extends ConsumerWidget {
  const ItemHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref){
    final item = ref.watch(itemProvider);

    print('build');

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          item.isEmpty ? Center(child: Text('No Data Found')) : Expanded(
            child: ListView.builder(
              itemCount: item.length,
                itemBuilder: (context,index){
                final itemDetail = item[index];
              return ListTile(
                title: Text(itemDetail.name),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: (){
                      ref.read(itemProvider.notifier).deleteItem(itemDetail.id);
                    }, icon: Icon(Icons.delete)),
                    IconButton(onPressed: (){
                      ref.read(itemProvider.notifier).updateItem(itemDetail.id, 'Updated item');
                    }, icon: Icon(Icons.edit)),
                  ],
                ),
              );
            }),
          )

        ],
      ),
floatingActionButton: FloatingActionButton(
    onPressed: (){
      ref.read(itemProvider.notifier).addItem('M.Gulsher');
    },
  child: Icon(Icons.add),
    ),
    );
  }
}
