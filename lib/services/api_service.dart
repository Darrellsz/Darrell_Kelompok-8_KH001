import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/nim_config.dart';
import '../models/task.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  Future<List<Task>> fetchInitialTasks() async {
    final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((e) => Task.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    throw Exception('Gagal memuat data awal (${response.statusCode})');
  }

  Future<Task> createTask({
    required String title,
    required double latitude,
    required double longitude,
  }) async {
    final formattedTitle = NimConfig.formatPostTitle(title);
    final payload = {
      'title': formattedTitle,
      'completed': false,
      'latitude': latitude,
      'longitude': longitude,
      'userId': 1,
    };

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Task(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: formattedTitle,
        completed: false,
        latitude: latitude,
        longitude: longitude,
      );
    }
    throw Exception('Gagal menambah tugas (${response.statusCode})');
  }

  Future<bool> deleteTask(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200 || response.statusCode == 204;
  }
}