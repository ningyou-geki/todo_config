import 'package:flutter/material.dart';

class TaskForm extends StatefulWidget {
  final String? initialTitle;  // 編集時の初期値
  final String? initialMemo;   // 編集時の初期値
  final Function(String title, String memo) onSubmit; // 入力後の処理

  const TaskForm({
    super.key,
    this.initialTitle,
    this.initialMemo,
    required this.onSubmit,
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _memoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // 初期値をセット（AddTask では空）
    _titleController.text = widget.initialTitle ?? '';
    _memoController.text = widget.initialMemo ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(
            labelText: 'タイトル',
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _memoController,
          decoration: const InputDecoration(
            labelText: 'メモ（任意）',
          ),
          maxLines: 3,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              final title = _titleController.text.trim();
              final memo  = _memoController.text.trim();

              if (title.isEmpty) return; // タイトルが空なら何もしない

              widget.onSubmit(title, memo);
            },
            child: const Text('保存'),
          ),
        ),
      ],
    );
  }
}