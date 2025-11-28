// edit_task_body.dart
import 'package:flutter/material.dart';
import '../../widgets/task_form.dart';

class EditTaskBody extends StatelessWidget {
  final Map<String, String> task;
  final void Function(String title, String memo) onSubmit;

  const EditTaskBody({super.key, required this.task, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TaskForm(
        initialTitle: task['title'] ?? '',
        initialMemo: task['memo'] ?? '',
        onSubmit: onSubmit,
      ),
    );
  }
}