import 'package:flutter/material.dart';
import 'package:todo/database/app_database.dart';
import 'package:todo/database/task_dao.dart';
import 'package:todo/models/task.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String selectedCategory = 'Work';
  final TextEditingController _titleController = TextEditingController();

  final Map<String, Color> categoryColors = {
    'Work': Colors.blue,
    'Personal': Colors.green,
    'Health': Colors.orange,
  };

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _saveTask() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a task title')),
      );
      return;
    }

    final db = await AppDatabase.getInstance();
    final TaskDao taskDao = db.taskDao;

    final newTask = Task(
      title: _titleController.text.trim(),
      mobile: "8958985139",
      category: selectedCategory,
      colorValue: categoryColors[selectedCategory]!.value,
      isDone: false,

    );

    await taskDao.insertTask(newTask);

    Navigator.pop(context);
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
        title: Text('Create New Task',
            style: TextStyle(color: Color(0xFF1E293B),
                fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('What needs to be done?',
                style: TextStyle(fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54)
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Color(0xFFE2E8F0)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: 'Enter task title...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.black38),
                ),
              ),
            ),
            SizedBox(height: 25),
            Text('Select Category',
                style: TextStyle(fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54)
            ),
            SizedBox(height: 12),
            Row(
              children: [
                _buildCategoryChip('Work', Colors.blue),
                SizedBox(width: 10),
                _buildCategoryChip('Personal', Colors.green),
                SizedBox(width: 10),
                _buildCategoryChip('Health', Colors.orange),
              ],
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _saveTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1E293B),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: Text('Save Task',
                    style: TextStyle(color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, Color color) {
    bool isSelected = selectedCategory == label;
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = label),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? color : Color(0xFFE2E8F0)),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.bold, fontSize: 14)),
      ),
    );
  }
}