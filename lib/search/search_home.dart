import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/search/search_provider.dart';


class SearchHome extends ConsumerWidget {
  const SearchHome({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    print('build');

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          TextField(
            onChanged: (value){
              ref.read(searchProvider.notifier).search(value);

            },
          ),
         Consumer(
             builder: (context,ref,child){
           final search = ref.watch(searchProvider);
           return  Text(search.search);
         }),
          Consumer(
              builder: (context,ref,child){
                final search = ref.watch(searchProvider.select((state)=>state.isChanged));
                return  Switch(value: search, onChanged: (value){
                  ref.read(searchProvider.notifier).isChanged(value);
                });
              })

        ],
      ),
    );
  }
}
