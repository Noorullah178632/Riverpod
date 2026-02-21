import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view/stateNotifierProvider_CRUD.dart';

class CrudOperation extends ConsumerStatefulWidget {
  const CrudOperation({super.key});

  @override
  ConsumerState<CrudOperation> createState() => _CrudOperationState();
}

class _CrudOperationState extends ConsumerState<CrudOperation> {
  @override
  Widget build(BuildContext context) {
    final g = ref.watch(operations);
    return Scaffold(
      body: g.isEmpty
          ? Center(child: Text("No item Fount"))
          : ListView.builder(
              itemCount: g.length,
              itemBuilder: (context, index) {
                final itemDetail = g[index];

                return ListTile(
                  title: Text(itemDetail.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          ref
                              .read(operations.notifier)
                              .updateData(itemDetail.id, "This is me ");
                        },
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () {
                          ref
                              .read(operations.notifier)
                              .deleteData(itemDetail.id);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(operations.notifier).addData("New Item added ");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
