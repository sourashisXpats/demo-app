import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final streamProvider = StreamProvider<double>((ref) async* {
  final random = Random();
  double currPrice = 100.0;

  while (true) {
    await Future.delayed(const Duration(seconds: 3));
    currPrice += random.nextDouble() * 4 - 2;
    yield double.parse(currPrice.toStringAsFixed(2));
  }
});