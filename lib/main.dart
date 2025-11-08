import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Import the CounterBloc we create below
import 'counter_bloc.dart';

void main() {
  runApp(const MyApp());
}

/// Simple Flutter app demonstrating BlocProvider and BlocBuilder.
///
/// The app uses `CounterBloc` (state is an `int`). Tapping the FAB sends
/// `CounterIncrementPressed` and the UI rebuilds showing the incremented value.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter BLoC Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Provide the CounterBloc to the widget subtree.
      home: BlocProvider(
        create: (_) => CounterBloc(),
        child: const MyHomePage(title: 'Flutter BLoC Home'),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        // Use BlocBuilder to rebuild when the integer state changes.
        child: BlocBuilder<CounterBloc, int>(
          builder: (context, count) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text('You have pushed the button this many times:'),
                Text(
                  '$count',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add an increment event to the CounterBloc
          context.read<CounterBloc>().add(CounterIncrementPressed());
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
