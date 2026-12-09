import 'package:flutter/material.dart';
import '../config/nim_config.dart';
import '../models/task.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';

class TaskProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final LocalStorageService _storageService = LocalStorageService();

  List<Task> _tasks = [];
  bool _isLoading = false;
  bool _isDarkMode = false;
  Locale _locale = NimConfig.defaultLocale;
  String? _lastMessage;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;
  Locale get locale => _locale;
  String? get lastMessage => _lastMessage;

  void clearMessage() {
    _lastMessage = null;
  }

  void seedTasks(List<Task> items) {
    _tasks = List<Task>.from(items);
    notifyListeners();
  }

  Future<void> initTasks() async {
    _isLoading = true;
    notifyListeners();

    try {
      List<Task> loaded = await _storageService.loadTasks();
      if (loaded.isEmpty) {
        loaded = await _apiService.fetchInitialTasks();
        await _storageService.saveTasks(loaded);
      }
      _tasks = loaded;
    } catch (e) {
      _lastMessage = 'Error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void changeLocale(Locale newLocale) {
    _locale = newLocale;
    notifyListeners();
  }

  Future<void> addTask(String title, double lat, double lng) async {
    _isLoading = true;
    notifyListeners();
    try {
      final created = await _apiService.createTask(
        title: title,
        latitude: lat,
        longitude: lng,
      );
      _tasks.insert(0, created);
      await _storageService.saveTasks(_tasks);
      _lastMessage = 'Tugas ditambahkan';
    } catch (e) {
      _lastMessage = 'Gagal tambah: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleTaskStatus(Task task) async {
    task.completed = !task.completed;
    notifyListeners();
    await _storageService.saveTasks(_tasks);
    _lastMessage = 'Status diperbarui';
  }

  Future<void> deleteTask(int id) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _apiService.deleteTask(id);
      _tasks.removeWhere((t) => t.id == id);
      await _storageService.saveTasks(_tasks);
      _lastMessage = 'Tugas dihapus';
    } catch (e) {
      _lastMessage = 'Gagal hapus: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}