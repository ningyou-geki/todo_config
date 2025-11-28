import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('ToDo List'),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            // 設定画面に遷移する場合
            // Navigator.push(context, ...);
          },
        ),
      ],
    );
  }

  // AppBar は高さを指定する必要がある
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}