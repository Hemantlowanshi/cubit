part of 'counter_bloc.dart';

@immutable
sealed class CounterState {
  final int count;
  const CounterState(this.count);
}

final class CounterInitial extends CounterState {
  const CounterInitial() : super(0);
}

class CounterValueUpdatedState extends CounterState {
  const CounterValueUpdatedState(super.count);
}
