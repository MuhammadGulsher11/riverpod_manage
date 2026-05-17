import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/family_builder/family_provider.dart';

class FamilyHome extends ConsumerWidget {
  const FamilyHome({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    Map<String,dynamic> map = {
      'id': 20,
    };
    final result = ref.watch(multiplierProvider(map));
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(result.toString())),
    );
  }
}
