import 'package:flutter/material.dart';
import 'edit_task_screen.dart';

class TaskDetailsScreen extends StatefulWidget {
  final String title;
  final String description;

  const TaskDetailsScreen({super.key, required this.title, required this.description});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditTaskScreen(
                    currentTitle: widget.title,
                    currentDesc: widget.description,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        key: UniqueKey(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Divider(),
            SizedBox(height: 10),
            Text(
              'Description:',
              style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              widget.description,
              style: TextStyle(fontSize: 18),
            ),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Task Deleted')),
                      );
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.delete),
                    label: Text('Delete Task'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}