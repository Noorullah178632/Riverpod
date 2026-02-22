import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view_model/get_api_view_model.dart';

class ApiGetView extends ConsumerStatefulWidget {
  const ApiGetView({super.key});

  @override
  ConsumerState<ApiGetView> createState() => _ApiGetViewState();
}

class _ApiGetViewState extends ConsumerState<ApiGetView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.invalidate(apiProvider);
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("Get Api through Riverpod "),
        centerTitle: true,
      ),
      body: Center(
        child: Consumer(
          builder: (context, r, child) {
            final ref = r.watch(apiProvider);
            return ref.when(
              skipLoadingOnRefresh: false,
              data: (data) => ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, item) {
                  final apiItem = data[item];
                  return ListTile(
                    trailing: Text(apiItem["id"].toString()),
                    title: Text(apiItem["title"]),
                    leading: Text(apiItem["body"]),
                  );
                },
              ),
              error: (stack, error) => Text("Error :${error.toString()} "),
              loading: () => CircularProgressIndicator(),
            );
          },
        ),
      ),
    );
  }
}
//https://jsonplaceholder.typicode.com/posts