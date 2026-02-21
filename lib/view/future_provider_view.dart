import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view_model/future_provider_view_model.dart';

class FutureProviderView extends ConsumerStatefulWidget {
  const FutureProviderView({super.key});

  @override
  ConsumerState<FutureProviderView> createState() => _FutureProviderViewState();
}

class _FutureProviderViewState extends ConsumerState<FutureProviderView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.invalidate(futureProvider);
        },
        child: Icon(Icons.refresh),
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Future Provider")),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            //watch the data
            final p = ref.watch(futureProvider);
            return p.when(
              skipLoadingOnRefresh: false,
              data: (data) => ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(data[index]));
                },
              ),
              error: (error, s) {
                return Text(error.toString());
              },
              loading: () => CircularProgressIndicator(color: Colors.blue),
            );
          },
        ),
      ),
    );
  }
}
