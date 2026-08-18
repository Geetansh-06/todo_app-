import 'package:flutter/material.dart';
import 'package:todo/database/app_database.dart';
import 'package:todo/database/task_dao.dart';
import 'package:todo/models/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TaskDao taskDao;
  List<Task> pendingTasks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final db = await AppDatabase.getInstance();
    taskDao = db.taskDao;
    final tasks = await taskDao.getPendingTasks();
    setState(() {
      pendingTasks = tasks;
      isLoading = false;
    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'My Tasks',
          style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: Color(0xFF64748B), size: 24),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            GestureDetector(
              onTap: () async {
                await Navigator.pushNamed(context, '/completed-tasks');
                _loadTasks();
              },
              child: Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.blue.withOpacity(0.25),
                        blurRadius: 12,
                        offset: Offset(0, 4)),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.assignment_turned_in_rounded, color: Colors.white, size: 26),
                        SizedBox(width: 12),
                        Text('View Completed Tasks',
                            style: TextStyle(color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                    Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 16),
                  ],
                ),
              ),
            ),
            SizedBox(height: 28),
            Text('Pending Tasks',
                style: TextStyle(fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                    letterSpacing: 0.3)),
            SizedBox(height: 14),
            Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : pendingTasks.isEmpty
                  ? Center(child: Text('No tasks yet, add a new one!',
                  style: TextStyle(color: Colors.black45)))
                  : ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: pendingTasks.length,
                itemBuilder: (context, index) {
                  final task = pendingTasks[index];
                  return _buildTaskCard(task);
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add-task');
          _loadTasks();
        },
        backgroundColor: Color(0xFF1E293B),
        elevation: 3,
        icon: Icon(Icons.add_rounded, color: Colors.white, size: 22),
        label: Text('Add Task',
            style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15)),
      ),
    );
  }

  Widget _buildTaskCard(Task data) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE2E8F0)),
        boxShadow: [
            BoxShadow(color: Color(0x03000000),
            blurRadius: 8,
            offset: Offset(0, 4)
        )
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () async {
              final updatedTask = data.copyWith(isDone: !data.isDone);
              await taskDao.updateTask(updatedTask);
              _loadTasks();
            },
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: data.isDone ? Colors.blue : Colors.transparent,
                border: Border.all(color: data.isDone ? Colors.blue : Color(0xFFCBD5E1), width: 2),
              ),
              child: data.isDone ? Icon(Icons.check, size: 14, color: Colors.white) : null,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: data.isDone ? Colors.black38 : Color(0xFF334155),
                    decoration: data.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                SizedBox(height: 6),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(data.colorValue).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    data.category,
                    style: TextStyle(fontSize: 11, color: Color(data.colorValue), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}