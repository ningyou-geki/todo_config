// edit_task_screen.dart
import 'package:flutter/material.dart';
import 'edit_task_body.dart';
import 'edit_taskbar.dart';

class EditTaskScreen extends StatelessWidget {
  final Map<String, String> task; // 編集対象のタスク

  const EditTaskScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EditTaskAppBar(),
      body: EditTaskBody(
        task: task,
        onSubmit: (title, memo) {
          Navigator.pop(context, {'title': title, 'memo': memo});
        },
      ),
    );
  }
}