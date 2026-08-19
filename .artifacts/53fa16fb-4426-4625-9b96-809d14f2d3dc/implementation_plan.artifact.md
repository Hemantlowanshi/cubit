# Refactor and Manage Counter Bloc

Improve the `CounterBloc` implementation to follow standard Bloc patterns by moving the counter state into the `CounterState` class. This makes the state management more robust, predictable, and easier to manage.

## Proposed Changes

### [Bloc Layer]

#### [MODIFY] [counter_state.dart](file:///Users/hexalitics/Desktop/Development/cubit/lib/bloc/counter/counter_state.dart)
- Update `CounterState` to include a `count` field.
- Add a constructor to initialize the count.

#### [MODIFY] [counter_event.dart](file:///Users/hexalitics/Desktop/Development/cubit/lib/bloc/counter/counter_event.dart)
- Add a `CounterResetEvent` to demonstrate extending functionality.

#### [MODIFY] [counter_bloc.dart](file:///Users/hexalitics/Desktop/Development/cubit/lib/bloc/counter/counter_bloc.dart)
- Remove the `int count` field from the Bloc class.
- Update event handlers to emit a new state with the updated count.
- Handle the new `CounterResetEvent`.

### [UI Layer]

#### [MODIFY] [homepage.dart](file:///Users/hexalitics/Desktop/Development/cubit/lib/homepage.dart)
- Update the UI to read the `count` from the `state` object in `BlocBuilder`.
- Add a "Reset" button to the UI.

## Verification Plan

### Manual Verification
- Run the app and verify that "Increment" increases the count.
- Verify that "Decrement" decreases the count.
- Verify that "Reset" sets the count back to 0.
