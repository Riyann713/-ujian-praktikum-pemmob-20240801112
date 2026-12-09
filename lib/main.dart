import 'package:flutter/material.dart';
import 'providers/app_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/task_list_screen.dart';
import 'screens/add_task_screen.dart';
import 'screens/task_detail_screen.dart';
import 'screens/summary_settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  final AppProvider? appProvider;

  const MyApp({super.key, this.appProvider});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppProvider _appProvider;

  @override
  void initState() {
    super.initState();
    _appProvider = widget.appProvider ?? AppProvider();
    _appProvider.addListener(_handleStateChange);
  }

  void _handleStateChange() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _appProvider.removeListener(_handleStateChange);
    if (widget.appProvider == null) {
      _appProvider.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.indigo,
        primary: Colors.indigo,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: false,
        elevation: 2,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
    );

    final darkTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.indigo,
        primary: Colors.indigoAccent,
        brightness: Brightness.dark,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.indigo.shade900,
        foregroundColor: Colors.white,
        centerTitle: false,
        elevation: 2,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
      ),
    );

    return MaterialApp(
      title: _appProvider.tr('appTitle'),
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _appProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(provider: _appProvider),
        '/tasks': (context) => TaskListScreen(provider: _appProvider),
        '/add-task': (context) => AddTaskScreen(provider: _appProvider),
        '/task-detail': (context) => TaskDetailScreen(provider: _appProvider),
        '/summary': (context) => SummarySettingsScreen(provider: _appProvider),
      },
    );
  }
}
