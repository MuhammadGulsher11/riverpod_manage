import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_manage/item/item_home.dart';
import 'package:riverpod_manage/post_req/post_home.dart';
import 'package:riverpod_manage/riverpod_examples/counter_state_provider.dart';
import 'package:riverpod_manage/home_screen.dart';
import 'package:riverpod_manage/riverpod_examples/stful_river_pod.dart';
import 'package:riverpod_manage/search/search_home.dart';
import 'package:riverpod_manage/stock_crypto/stock_home.dart';

import 'family_builder/family_home.dart';
import 'favourite_app/fav_home.dart';
import 'future_builder/future_home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home:FamilyHome(),

      ),
    );
  }
}
