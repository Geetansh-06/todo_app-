import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:todo/models/task.dart';
import 'package:todo/database/task_dao.dart';

part 'app_database.g.dart';

@Database(version: 4, entities: [Task])
abstract class AppDatabase extends FloorDatabase {
  TaskDao get taskDao;

  static AppDatabase? _instance;

  static Future<AppDatabase> getInstance() async {
    _instance ??= await $FloorAppDatabase.databaseBuilder('student_database.db').build();
    return _instance!;
  }
}
