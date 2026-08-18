import 'package:floor/floor.dart';
import 'package:todo/models/task.dart';

@dao
abstract class TaskDao {
  @Query('SELECT * FROM Task WHERE isDone = 0')
  Future<List<Task>> getPendingTasks();

  @Query('SELECT * FROM Task WHERE isDone = 1')
  Future<List<Task>> getCompletedTasks();

  @insert
  Future<void> insertTask(Task task);

  @update
  Future<void> updateTask(Task task);

  @delete
  Future<void> deleteTask(Task task);
}

