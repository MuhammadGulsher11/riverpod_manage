import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final counter = StateProvider<int>((ref){
  return 0;
});

final switchProvider = StateProvider<bool>((ref){
  return false;
});

class CounterWithStateful extends ConsumerStatefulWidget {
  const CounterWithStateful({super.key});

  @override
  ConsumerState<CounterWithStateful> createState() => _CounterWithStatefulState();
}

class _CounterWithStatefulState extends ConsumerState<CounterWithStateful> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // ref.read(switchProvider.notifier).state = true;
  }
  @override
  Widget build(BuildContext context) {
    print('build1');

    return Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Counter App')),
        ),
        body: Column(
          children: [
            Consumer(
                builder: (context,ref,child){
                  final tempCounter = ref.watch(counter);
                  print('build 2');
                  return Center(child: Text(tempCounter.toString(),style: TextStyle(fontSize: 50),));
                }),
            Consumer(
                builder: (context,ref,child){
                  final count = ref.watch(switchProvider);
                  print('build 3');
                  return Switch(value: count, onChanged: (value){
                    ref.read(switchProvider.notifier).state = value;
                  });
                }),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                    onPressed: (){
                      ref.read(counter.notifier).state++;

                    }, child: Text('+')),
                ElevatedButton(
                    onPressed: (){
                      ref.read(counter.notifier).state--;

                    }, child: Text('-')),
              ],
            )
          ],
        )
    );
  }
}
