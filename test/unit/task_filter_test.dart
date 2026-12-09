import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/models/task.dart';

void main() {
  group('Unit Test 2: Logika Filter & Perhitungan Status Tugas', () {
    test('Berhasil menghitung jumlah tugas Completed vs Pending', () {
      final tasks = [
        Task(id: 1, title: 'Tugas 1 - 20240801112', completed: true, latitude: 0, longitude: 0),
        Task(id: 2, title: 'Tugas 2 - 20240801112', completed: false, latitude: 0, longitude: 0),
        Task(id: 3, title: 'Tugas 3 - 20240801112', completed: true, latitude: 0, longitude: 0),
        Task(id: 4, title: 'Tugas 4 - 20240801112', completed: false, latitude: 0, longitude: 0),
      ];

      final completedCount = tasks.where((t) => t.completed).length;
      final pendingCount = tasks.where((t) => !t.completed).length;

      expect(tasks.length, equals(4));
      expect(completedCount, equals(2));
      expect(pendingCount, equals(2));
    });

    test('Berhasil memfilter tugas berdasarkan status', () {
      final tasks = [
        Task(id: 1, title: 'Tugas 1', completed: true, latitude: 0, longitude: 0),
        Task(id: 2, title: 'Tugas 2', completed: false, latitude: 0, longitude: 0),
        Task(id: 3, title: 'Tugas 3', completed: false, latitude: 0, longitude: 0),
      ];

      final pendingTasks = tasks.where((t) => !t.completed).toList();
      final completedTasks = tasks.where((t) => t.completed).toList();

      expect(pendingTasks.length, equals(2));
      expect(completedTasks.length, equals(1));
      expect(pendingTasks.first.id, equals(2));
    });
  });
}
