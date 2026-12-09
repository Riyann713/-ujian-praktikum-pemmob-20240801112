import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../models/task.dart';

class TaskService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/todos';

  Future<File> _getLocalFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/tasks.json');
  }

  Future<List<Task>> loadTasks() async {
    try {
      final file = await _getLocalFile();
      if (await file.exists()) {
        final content = await file.readAsString();
        if (content.trim().isNotEmpty) {
          final List<dynamic> jsonList = jsonDecode(content);
          return jsonList.map((json) => Task.fromJson(json)).toList();
        }
      }
    } catch (_) {}

    final initialTasks = await fetchTasksFromApi();
    await saveTasksToLocal(initialTasks);
    return initialTasks;
  }

  Future<List<Task>> fetchTasksFromApi() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((item) {
          return Task(
            id: item['id'],
            title: item['title'] ?? '',
            completed: item['completed'] == true,
            latitude: 0.0,
            longitude: 0.0,
          );
        }).toList();
      }
    } catch (_) {}

    return [
      Task(id: 1, title: 'delectus aut autem - 20240801112', completed: false, latitude: -6.1754, longitude: 106.8272),
      Task(id: 2, title: 'quis ut nam facilis et officia qui - 20240801112', completed: false, latitude: -6.1754, longitude: 106.8272),
      Task(id: 3, title: 'fugiat veniam minus - 20240801112', completed: false, latitude: -6.1754, longitude: 106.8272),
      Task(id: 4, title: 'et porro tempora - 20240801112', completed: true, latitude: -6.1754, longitude: 106.8272),
      Task(id: 5, title: 'laboriosam mollitia et enim quasi adipisci quia provident - 20240801112', completed: false, latitude: -6.1754, longitude: 106.8272),
    ];
  }

  Future<void> saveTasksToLocal(List<Task> tasks) async {
    try {
      final file = await _getLocalFile();
      final jsonList = tasks.map((task) => task.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (_) {}
  }

  Future<Task?> addTaskApi(Task newTask) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'title': newTask.title,
          'completed': newTask.completed,
          'latitude': newTask.latitude,
          'longitude': newTask.longitude,
          'userId': 1,
        }),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return newTask.copyWith(
          id: data['id'] is int ? data['id'] : DateTime.now().millisecondsSinceEpoch,
        );
      }
    } catch (_) {}
    return newTask;
  }

  Future<bool> deleteTaskApi(int taskId) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/$taskId'));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
