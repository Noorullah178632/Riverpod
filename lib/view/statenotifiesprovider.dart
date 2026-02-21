import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view/statenotifierprovider_handle.dart';

class Statenotifiesprovider extends ConsumerStatefulWidget {
  const Statenotifiesprovider({super.key});

  @override
  ConsumerState<Statenotifiesprovider> createState() =>
      _StatenotifiesproviderState();
}

class _StatenotifiesproviderState extends ConsumerState<Statenotifiesprovider> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("state notifier provider")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Consumer(
            builder: (context, ref, child) {
              print("switcch build");
              final c = ref.watch(
                searchProvider.select((state) => state.isChange),
              );
              return Switch(
                value: c,
                onChanged: (value) {
                  ref.read(searchProvider.notifier).isChange(value);
                },
              );
            },
          ),
          Center(
            child: Container(
              width: 300,
              child: TextField(
                onChanged: (value) {
                  ref.read(searchProvider.notifier).search(value);
                },
              ),
            ),
          ),
          Consumer(
            builder: (context, ref, child) {
              print("text build");
              final g = ref.watch(
                searchProvider.select((state) => state.search),
              );
              return Center(child: Text(g));
            },
          ),
        ],
      ),
    );
  }
}
