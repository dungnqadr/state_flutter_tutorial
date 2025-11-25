import 'package:bloc_tutorial/models/riverpod_models.dart';
import 'package:flutter_riverpod/legacy.dart';

final riverpodCounter = StateProvider<int>((ref) {
  return 0;
});

final riverpodCounterModel = ChangeNotifierProvider<RiverpodModels>((ref) {
  return RiverpodModels(counter: 0);
});
