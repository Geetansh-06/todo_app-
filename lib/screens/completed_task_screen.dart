import 'package:flutter/material.dart';
import 'package:todo/database/app_database.dart';
import 'package:todo/database/task_dao.dart';
import 'package:todo/models/task.dart';

class CompletedTasksScreen extends StatefulWidget {
  const CompletedTasksScreen({super.key});

  @override
  State<CompletedTasksScreen> createState() => _CompletedTasksScreenState();
}

class _CompletedTasksScreenState extends State<CompletedTasksScreen> {
  late TaskDao taskDao;
  List<Task> completedTasks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final db = await AppDatabase.getInstance();
    taskDao = db.taskDao;
    final tasks = await taskDao.getCompletedTasks();
    setState(() {
      completedTasks = tasks;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Color(0xFF1E293B), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Completed Tasks', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold)),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : completedTasks.isEmpty
          ? Center(child: Text('No completed tasks yet', style: TextStyle(color: Colors.black45, fontSize: 15)))
          : ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: completedTasks.length,
        itemBuilder: (context, index) => _buildTaskCard(completedTasks[index]),
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () async {
              final updatedTask = task.copyWith(isDone: false);
              await taskDao.updateTask(updatedTask);
              _loadTasks();
            },
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.blue),
              child: Icon(Icons.check, size: 14, color: Colors.white),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black38, decoration: TextDecoration.lineThrough),
                ),
                SizedBox(height: 6),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Color(task.colorValue).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                  child: Text(task.category, style: TextStyle(fontSize: 11, color: Color(task.colorValue), fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () async {
              await taskDao.deleteTask(task);
              _loadTasks();
            },
          ),
        ],
      ),
    );
  }
}