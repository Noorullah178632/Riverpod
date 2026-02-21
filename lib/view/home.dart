import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/main.dart';
// for stateless widget //
// class Home extends ConsumerWidget {
//   const Home({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     //final g = ref.watch(greet);
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(backgroundColor: Colors.blue),
//       body: Container(child: Center(child: Text(ref.watch(greet)))),
//     );
//   }
// }
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Container(
        child: Center(
          child: Consumer(
            builder: (context, ref, child) {
              final g = ref.watch(greet);
              return Text(g);
            },
          ),
        ),
      ),
    );
  }
}
