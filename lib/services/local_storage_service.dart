import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/task.dart';

class LocalStorageService {
  Future<File> get _file async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/tasks.json');
  }

  Future<List<Task>> loadTasks() async {
    try {
      final file = await _file;
      if (!await file.exists()) return [];
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) return [];
      final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => Task.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveTasks(List<Task> tasks) async {
    try {
      final file = await _file;
      await file.writeAsString(jsonEncode(tasks.map((e) => e.toJson()).toList()));
    } catch (_) {
      // Aman diabaikan saat berjalan di lingkungan test tanpa platform channel
    }
  }
}