import 'dart:math';

import 'package:cubit/cubit/counter/counterState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<Counterstate> {
  CounterCubit() : super(CounterInitialState());

  int count = 0;

  void increment() {
    count++;
    emit(CounterIncrementState());
  }

  void decrement(){
    count--;
    emit(CounterDecrementState());
  }

}