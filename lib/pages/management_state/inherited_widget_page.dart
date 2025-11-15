import 'package:flutter/material.dart';

class CounterInherited extends InheritedWidget {
  const CounterInherited({
    super.key,

    required this.counter,
    required this.increment,
    required this.decrement,
    required super.child,
  });

  final int counter;
  final VoidCallback increment;
  final VoidCallback decrement;

  static CounterInherited? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CounterInherited>();
  }

  @override
  bool updateShouldNotify(covariant CounterInherited oldWidget) {
    return counter != oldWidget.counter;
  }
}

class CounterProvider extends StatefulWidget {
  final Widget child;

  const CounterProvider({super.key, required this.child});

  @override
  State<CounterProvider> createState() => _CounterProviderState();
}

class _CounterProviderState extends State<CounterProvider> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CounterInherited(
      counter: _counter,
      increment: _incrementCounter,
      decrement: _decrementCounter,
      child: widget.child,
    );
  }
}

class InheritedWidgetPage extends StatelessWidget {
  const InheritedWidgetPage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return CounterProvider(
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Builder(
                  builder: (context) {
                    final counterInherited = CounterInherited.of(context);
                    return Text(
                      '${counterInherited?.counter ?? 0}',
                      style: Theme.of(context).textTheme.headlineMedium,
                    );
                  },
                ),

                Builder(
                  builder: (context) {
                    final counterInherited = CounterInherited.of(context);
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FloatingActionButton(
                          heroTag: 'decrement',
                          onPressed: counterInherited?.decrement,
                          tooltip: 'Decrement',
                          child: const Icon(Icons.remove),
                        ),
                        SizedBox(width: 16),
                        FloatingActionButton(
                          heroTag: 'increment',
                          onPressed: counterInherited?.increment,
                          tooltip: 'Increment',
                          child: const Icon(Icons.add),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
