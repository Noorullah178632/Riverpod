import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_journey/view/api_get_view.dart';
import 'package:riverpod_journey/view/family_provider_view.dart';

import 'package:riverpod_journey/view/stream_provider.dart';

final greet = Provider<String>((ref) {
  return "Noorullah";
});
void main() {
  runApp(
    ProviderScope //root widget that handle all the provider state
    (child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: FamilyProviderView(),
    );
  }
}
