import 'package:flutter/material.dart';

class TaskItem extends StatelessWidget {
  final String title;
  final String? memo; // memoをnullableに
  final bool isDone;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const TaskItem({
    super.key,
    required this.title,
    this.memo,
    required this.isDone,
    required this.onChanged,
    required this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: isDone,
        onChanged: onChanged,
      ),
      title: Text(
        title,
        style: TextStyle(
          decoration: isDone ? TextDecoration.lineThrough : TextDecoration.none,
        ),
      ),
      subtitle: memo != null && memo!.isNotEmpty ? Text(memo!) : null,
      onTap: onTap,
      trailing: onDelete != null
          ? IconButton(
              icon: const Icon(Icons.delete),
              onPressed: onDelete,
            )
          : null,
    );
  }
}