import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/models/task.dart';

void main() {
  group('Unit Test 1: Model Task (Task.fromJson & Task.toJson)', () {
    test('Berhasil mengonversi JSON /todos menjadi objek Task', () {
      final json = {
        'id': 1,
        'title': 'Mengerjakan Praktikum Flutter - 20240801112',
        'completed': false,
        'latitude': -6.1754,
        'longitude': 106.8272,
      };

      final task = Task.fromJson(json);

      expect(task.id, equals(1));
      expect(task.title, equals('Mengerjakan Praktikum Flutter - 20240801112'));
      expect(task.completed, isFalse);
      expect(task.latitude, equals(-6.1754));
      expect(task.longitude, equals(106.8272));
    });

    test('Berhasil mengonversi objek Task kembali ke JSON', () {
      final task = Task(
        id: 10,
        title: 'Tugas Mobile - 20240801112',
        completed: true,
        latitude: -6.2000,
        longitude: 106.8000,
      );

      final json = task.toJson();

      expect(json['id'], equals(10));
      expect(json['title'], equals('Tugas Mobile - 20240801112'));
      expect(json['completed'], isTrue);
      expect(json['latitude'], equals(-6.2000));
      expect(json['longitude'], equals(106.8000));
    });
  });
}
