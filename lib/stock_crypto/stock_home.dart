import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/stock_crypto/stock_provider.dart';

class StockHome extends ConsumerWidget {
  const StockHome({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    print('build');
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Stock Price')),
      ),
      body: Consumer(builder: (context,ref,child){
        final provider = ref.watch(stockPriceProvider);
        return Center(
          child: provider.when(
            skipLoadingOnRefresh: false,
            data: (price)=>Text(price.toString(),style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),),
            error: (error,stackTrace)=>TextButton(onPressed: (){
              ref.invalidate(stockPriceProvider);
            }, child: Text('Error $error')),
            loading: ()=>Center(child: CircularProgressIndicator()),
          ),
        );
      })
    );
  }
}

