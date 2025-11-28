import 'package:flutter/material.dart';
import '../../widgets/task_form.dart';   // ← TaskFormを使う前提

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('タスクを追加'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TaskForm(
          // TaskForm から入力が完了したら呼ばれる
          onSubmit: (title, memo) {
            Navigator.pop(context, {
              'title': title,
              'memo': memo,
            });
          },
        ),
      ),
    );
  }
}