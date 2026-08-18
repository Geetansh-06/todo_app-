import 'package:flutter/material.dart';

class EditTaskScreen extends StatefulWidget {
  final String currentTitle;
  final String currentDesc;

  const EditTaskScreen({super.key, required this.currentTitle, required this.currentDesc});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  late TextEditingController _editTitleController;
  late TextEditingController _editDescController;

  @override
  void initState() {
    super.initState();
    _editTitleController = TextEditingController(text: widget.currentTitle);
    _editDescController = TextEditingController(text: widget.currentDesc);
  }

  @override
  void dispose() {
    _editTitleController.dispose();
    _editDescController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Edit Task')),
      body: Padding(
        padding:  EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _editTitleController,
              decoration:  InputDecoration(
                labelText: 'Edit Title',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: _editDescController,
              maxLines: 4,
              decoration:  InputDecoration(
                labelText: 'Edit Description',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Changes Saved!')),
                  );
                  // Do baar pop kiya taaki Edit aur Details dono se nikal kar sidhe Home par jaye updated state dekhne
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text('Update Task', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}