import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:riverpod/riverpod.dart';

final apiProvider = FutureProvider<List<dynamic>>((ref) async {
  try {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Server Error : ${response.statusCode}");
    }
  } on SocketException {
    throw Exception("No Internet Connection");
  }
});
