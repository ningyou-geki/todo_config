import 'package:flutter/material.dart';

class EditTaskAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EditTaskAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('タスクを編集'),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}