import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircularProgressIndicator.adaptive(),
            ElevatedButton(
              onPressed: () async {
                int number = 42;
                final result = await compute((value) {
                  return FibonacciTask(value).run();
                }, number);

                print('$result mlsakk$number');
              },
              child: const Text('Run Blocking Task'),
            ),
          ],
        ),
      ),
    );
  }
}

class FibonacciTask {
  final int number;

  FibonacciTask(this.number);

  int run() {
    return fibonacci(number);
  }

  int fibonacci(int n) {
    if (n <= 1) return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
  }
}
