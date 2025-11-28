// add_task_body.dart
import 'package:flutter/material.dart';
import '../../widgets/task_form.dart';

class AddTaskBody extends StatelessWidget {
  final void Function(String title, String memo) onSubmit;

  const AddTaskBody({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TaskForm(
        onSubmit: onSubmit, // 型が一致
      ),
    );
  }
}