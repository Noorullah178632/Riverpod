import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view_model/family_provider_view_model.dart';

class FamilyProviderView extends ConsumerStatefulWidget {
  const FamilyProviderView({super.key});

  @override
  ConsumerState<FamilyProviderView> createState() => _FamilyProviderViewState();
}

class _FamilyProviderViewState extends ConsumerState<FamilyProviderView> {
  @override
  Widget build(BuildContext context) {
    final r = ref.watch(familyProvider(4));
    return Scaffold(
      appBar: AppBar(title: Text("Family Provider"), centerTitle: true),
      body: r.when(
        data: (data) => Text(data.toString()),
        error: (stack, error) => Text(error.toString()),
        loading: () => CircularProgressIndicator(),
      ),
    );
  }
}
