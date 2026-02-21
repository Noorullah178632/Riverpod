import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view_model/future_provider_view_model.dart';

class StreamProviderView extends ConsumerStatefulWidget {
  const StreamProviderView({super.key});

  @override
  ConsumerState<StreamProviderView> createState() => _StreamProviderState();
}

class _StreamProviderState extends ConsumerState<StreamProviderView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            final s = ref.watch(streamProvider);
            return s.when(
              data: (data) => Text("count: $data"),
              error: (error, s) => Text(error.toString()),
              loading: () => CircularProgressIndicator(color: Colors.blue),
            );
          },
        ),
      ),
    );
  }
}
