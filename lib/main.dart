import 'package:flutter/material.dart';
import 'package:todo/screens/completed_task_screen.dart' show CompletedTasksScreen;
import 'package:todo/screens/setting_screen.dart' show SettingsScreen;
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_task_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => HomeScreen(),
        '/add-task': (context) => AddTaskScreen(),
        '/completed-tasks': (context) => CompletedTasksScreen(),
        '/settings': (context) => SettingsScreen(),
      },
    );
  }
}

