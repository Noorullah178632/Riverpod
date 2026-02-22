import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("Get Api through Riverpod "),
        centerTitle: true,
      ),
      body: Text("data"),
    );
  }
}
//https://jsonplaceholder.typicode.com/posts