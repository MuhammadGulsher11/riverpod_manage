import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/future_builder/future_provider.dart';


class FutureHome extends ConsumerWidget {
  const FutureHome({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final provider = ref.watch(futureProvider);
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: provider.when(
          skipLoadingOnRefresh: false,
            data: (value)=>ListView.builder(
              // scrollDirection: Axis.horizontal,
            itemCount: value.length,
                itemBuilder: (context,index){
              return Text(value[index].toString());
            }) ,
            error: (error,stackTrace) =>Text(error.toString()),
            loading: () => Center(child: CircularProgressIndicator())),),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.refresh),
          onPressed: (){
        ref.invalidate(futureProvider);
      }),
    );
  }
}
