// add_task_screen.dart
import 'package:flutter/material.dart';
import 'add_taskbar.dart';
import 'add_task_body.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AddTaskAppBar(),
      body: AddTaskBody(
        onSubmit: (String title, String memo) {
          // 戻り値でタスクを返す
          Navigator.pop(context, {'title': title, 'memo': memo});
        },
      ),
    );
  }
}