import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/post_req/post_provider.dart';

class PostHome extends ConsumerWidget {
  const PostHome({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final provider = ref.watch(postProvider);
    return Scaffold(
      appBar: AppBar(),
      body: provider.when(
        skipLoadingOnRefresh: false,

        data: (value)=>ListView.builder(
          itemCount: value.length,
            itemBuilder: (context, index){
          final item = value[index];
          return Card(
            child: ListTile(
            title: Text(item.title),
              subtitle: Text(item.body),
            ),
          );

        }),
          error: (error,stackTrace)=>Center(child:TextButton(onPressed: (){
            ref.invalidate(postProvider);
          }, child:  Text(error.toString()))),
          loading: ()=>Center(child: CircularProgressIndicator()),
      ),


    );
  }
}


