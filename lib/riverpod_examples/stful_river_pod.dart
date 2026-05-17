import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final hello = Provider<String>((ref){
  return 'Subscribe';
});

final age = Provider<int>((ref){
  return 22;
});

class StfulRiverPod extends ConsumerStatefulWidget {
  const StfulRiverPod({super.key});

  @override
  ConsumerState<StfulRiverPod> createState() =>_StfulRiverPodState();
}

class _StfulRiverPodState extends ConsumerState<StfulRiverPod> {
  @override
  Widget build(BuildContext context) {
    final subscribe = ref.watch(hello);
    final tempAge = ref.watch(age);
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(subscribe+ " " + tempAge.toString(),style: TextStyle(fontSize: 50),),),
    );
  }
}
