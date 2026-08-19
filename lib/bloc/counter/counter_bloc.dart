import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterInitial()) {
    on<CounterIncrementEvent>((event, emit) {
      emit(CounterValueUpdatedState(state.count + 1));
    });

    on<CounterDecrementEvent>((event, emit) {
      emit(CounterValueUpdatedState(state.count - 1));
    });

    on<CounterResetEvent>((event, emit) {
      emit(const CounterInitial());
    });
  }
}
