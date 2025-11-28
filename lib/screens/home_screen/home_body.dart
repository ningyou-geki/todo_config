import 'package:flutter/material.dart';
import '../../widgets/task_item.dart';

class HomeBody extends StatelessWidget {
  final List<Map<String, dynamic>> tasks;
  final void Function(int, bool) onToggleDone;
  final void Function(int) onTapTask;
  final void Function(int)? onDeleteTask; // 削除用コールバック

  const HomeBody({
    super.key,
    required this.tasks,
    required this.onToggleDone,
    required this.onTapTask,
    this.onDeleteTask,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(child: Text('タスクはまだありません'));
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskItem(
          title: task['title'],
          memo: task['memo'],
          isDone: task['isDone'] ?? false,
          onChanged: (value) => onToggleDone(index, value ?? false),
          onTap: () => onTapTask(index),
          onDelete: onDeleteTask != null ? () => onDeleteTask!(index) : null, // 追加
        );
      },
    );
  }
}