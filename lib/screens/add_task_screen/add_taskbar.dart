import 'package:flutter/material.dart';

class AddTaskAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AddTaskAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('タスクを追加'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          Navigator.pop(context); // 戻るボタン
        },
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.check),
          onPressed: () {
            // ここではフォームの保存処理を呼ぶことも可能
            // 例: context.read<FormController>().save();
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}