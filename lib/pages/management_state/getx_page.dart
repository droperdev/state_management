import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  var count = 0.obs;

  void increment() => count++;

  void decrement() => count--;

  void reset() => count.value = 0;

  int get doubleCount => count.value * 2;
}

class GetxPage extends StatelessWidget {
  final CounterController controller = Get.put(CounterController());

  GetxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Text(
                '${controller.count.value}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Obx(
              () => Text(
                'Double: ${controller.doubleCount}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'decrement',
                  onPressed: controller.decrement,
                  tooltip: 'Decrement',
                  child: const Icon(Icons.remove),
                ),
                SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'increment',
                  onPressed: controller.increment,
                  tooltip: 'Increment',
                  child: const Icon(Icons.add),
                ),
                SizedBox(width: 16),
                FloatingActionButton(
                  heroTag: 'reset',
                  onPressed: controller.reset,
                  tooltip: 'Reset',
                  child: const Icon(Icons.refresh),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
