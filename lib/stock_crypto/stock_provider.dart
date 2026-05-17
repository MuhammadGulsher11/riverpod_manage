

import 'dart:math';

import 'package:riverpod/riverpod.dart';

final stockPriceProvider = StreamProvider((ref) async*{
  final random = Random();
  double currentPrice = 100.0;//Starting Stock Price

  while(true){
    await Future.delayed(Duration(seconds: 1));
  //   Simulate Price Fluctuations

    currentPrice += random.nextDouble() * 4 - 2;//Random changes between +2 ,-2

    yield double.parse(currentPrice.toStringAsFixed(2));
  }


});