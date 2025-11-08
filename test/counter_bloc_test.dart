// Unit test for CounterBloc using bloc_test

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_bloc_counter/counter_bloc.dart';

void main() {
  group('CounterBloc', () {
    // Verify that when the increment event is added the bloc emits [1]
    blocTest<CounterBloc, int>(
      'emits [1] when CounterIncrementPressed is added',
      build: () => CounterBloc(),
      act: (bloc) => bloc.add(CounterIncrementPressed()),
      expect: () => <int>[1],
    );
  });
}
