import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/main.dart';
import 'package:ujian_praktikum/models/task.dart';
import 'package:ujian_praktikum/providers/app_provider.dart';

void main() {
  group('Widget Test 3: Antarmuka & Judul AppBar NIM', () {
    testWidgets('Memastikan judul AppBar memuat NIM 20240801112 dan navigasi berfungsi', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.0;

      final testProvider = AppProvider(
        initialTasks: [
          Task(id: 1, title: 'Tugas Test 1 - 20240801112', completed: false, latitude: -6.1754, longitude: 106.8272),
        ],
      );

      await tester.pumpWidget(MyApp(appProvider: testProvider));
      await tester.pumpAndSettle();

      // Verify Splash screen displays NIM 20240801112
      expect(find.text('20240801112'), findsOneWidget);

      // Tap Enter App button
      final enterButton = find.text('Masuk ke Aplikasi');
      expect(enterButton, findsOneWidget);
      await tester.tap(enterButton);
      await tester.pumpAndSettle();

      // Verify AppBar title on main task list screen contains NIM 20240801112
      expect(find.text('Task Manager - 20240801112'), findsOneWidget);

      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
    });
  });
}
