import 'package:flutter_riverpod/flutter_riverpod.dart';

final familyProvider = FutureProvider.family<int, int>((ref, num) {
  return num + 3;
});
