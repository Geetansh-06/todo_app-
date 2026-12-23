
import 'dart:async';

import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:todo/models/task.dart';
import 'package:todo/database/task_dao.dart';

part 'app_database.g.dart';

@Database(
  version: 4,
  entities: [Task],
)
abstract class AppDatabase extends FloorDatabase {
  TaskDao get taskDao;

  static AppDatabase? _instance;

  static Future<AppDatabase> getInstance() async {
    _instance ??= await $FloorAppDatabase
        .databaseBuilder('student_database.db')
        .addMigrations([
      Migration(1, 4, (database) async {
        await database.execute(
          "ALTER TABLE Task ADD COLUMN mobile TEXT NOT NULL DEFAULT ''",
        );
      }),
    ])
        .build();

    return _instance!;
  }
}
