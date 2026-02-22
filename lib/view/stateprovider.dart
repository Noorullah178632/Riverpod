import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final counterProvider = StateProvider<int>((ref) {
  return 0;
});
final switchProvider = StateProvider<bool>((ref) => false);

class Stateprovider extends ConsumerStatefulWidget {
  const Stateprovider(int Function(dynamic ref) param0, {super.key});

  @override
  ConsumerState<Stateprovider> createState() => _StateproviderState();
}

class _StateproviderState extends ConsumerState<Stateprovider> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            child: Center(
              child: Consumer(
                builder: (context, ref, child) {
                  final g = ref.watch(counterProvider);
                  return Text(g.toString());
                },
              ),
            ),
          ),
          Container(
            child: Center(
              child: Consumer(
                builder: (context, ref, child) {
                  final g = ref.watch(switchProvider);
                  return Switch(
                    value: g,
                    onChanged: (value) {
                      ref.read(switchProvider.notifier).state = value;
                    },
                  );
                },
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //decrement
              ElevatedButton(
                onPressed: () {
                  ref.read(counterProvider.notifier).state--;
                },
                child: Text("-"),
              ),
              //increment
              ElevatedButton(
                onPressed: () {
                  ref.read(counterProvider.notifier).state++;
                },
                child: Text("+"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
