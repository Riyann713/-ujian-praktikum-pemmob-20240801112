import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';
import '../l10n/app_translations.dart';

class AppProvider extends ChangeNotifier {
  final TaskService _taskService;

  List<Task> _tasks = [];
  bool _isLoading = false;
  bool _isDarkMode = false;
  String _languageCode = 'id';
  String _searchQuery = '';
  String _filterStatus = 'all';
  final String _nim = '20240801112';

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;
  String get languageCode => _languageCode;
  String get searchQuery => _searchQuery;
  String get filterStatus => _filterStatus;
  String get nim => _nim;

  String tr(String key) => AppTranslations.getText(key, _languageCode);

  int get completedCount => _tasks.where((t) => t.completed).length;
  int get pendingCount => _tasks.where((t) => !t.completed).length;
  int get totalCount => _tasks.length;

  List<Task> get filteredTasks {
    return _tasks.where((task) {
      final matchesSearch = task.title.toLowerCase().contains(_searchQuery.toLowerCase());
      if (_filterStatus == 'completed') {
        return matchesSearch && task.completed;
      } else if (_filterStatus == 'pending') {
        return matchesSearch && !task.completed;
      }
      return matchesSearch;
    }).toList();
  }

  AppProvider({TaskService? taskService, List<Task>? initialTasks})
      : _taskService = taskService ?? TaskService() {
    if (initialTasks != null) {
      _tasks = initialTasks;
    } else {
      init();
    }
  }

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    _tasks = await _taskService.loadTasks();

    _isLoading = false;
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setLanguage(String lang) {
    if (lang == 'id' || lang == 'en') {
      _languageCode = lang;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilterStatus(String status) {
    _filterStatus = status;
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    _isLoading = true;
    notifyListeners();

    final createdTask = await _taskService.addTaskApi(task);
    final taskToAdd = createdTask ?? task;

    _tasks.insert(0, taskToAdd);
    await _taskService.saveTasksToLocal(_tasks);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleTaskStatus(int id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(completed: !_tasks[index].completed);
      await _taskService.saveTasksToLocal(_tasks);
      notifyListeners();
    }
  }

  Future<void> deleteTask(int id) async {
    _isLoading = true;
    notifyListeners();

    await _taskService.deleteTaskApi(id);
    _tasks.removeWhere((t) => t.id == id);
    await _taskService.saveTasksToLocal(_tasks);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshTasks() async {
    _isLoading = true;
    notifyListeners();

    _tasks = await _taskService.fetchTasksFromApi();
    await _taskService.saveTasksToLocal(_tasks);

    _isLoading = false;
    notifyListeners();
  }
}
