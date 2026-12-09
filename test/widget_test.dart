import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/main.dart';
import 'package:ujian_praktikum/models/task.dart';
import 'package:ujian_praktikum/providers/app_provider.dart';

void main() {
  testWidgets('Aplikasi dapat dirender dengan sukses', (WidgetTester tester) async {
    final testProvider = AppProvider(
      initialTasks: [
        Task(id: 1, title: 'Tugas Demo - 20240801112', completed: false, latitude: 0, longitude: 0),
      ],
    );
    await tester.pumpWidget(MyApp(appProvider: testProvider));
    await tester.pumpAndSettle();

    expect(find.text('20240801112'), findsOneWidget);
  });
}
