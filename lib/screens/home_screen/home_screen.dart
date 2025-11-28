import 'package:flutter/material.dart';
import 'home_appbar.dart';
import 'home_body.dart';
import '../add_task_screen/add_task_screen.dart';
import '../edit_task_screen/edit_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> tasks = [];

  void _handleToggle(int index, bool value) {
    setState(() {
      tasks[index]['isDone'] = value;
    });
  }

  void _handleTap(int index) async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (_) => EditTaskScreen(
          task: {
            'title': tasks[index]['title'],
            'memo': tasks[index]['memo'],
          },
        ),
      ),
    );

    if (result != null) {
      setState(() {
        tasks[index]['title'] = result['title'];
        tasks[index]['memo'] = result['memo'];
      });
    }
  }

  // ここが削除関数
  void _deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),
      body: HomeBody(
        tasks: tasks,
        onToggleDone: _handleToggle,
        onTapTask: _handleTap,
        onDeleteTask: _deleteTask, // 追加
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push<Map<String, String>>(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );

          if (result != null) {
            setState(() {
              tasks.add({
                'title': result['title'],
                'memo': result['memo'],
                'isDone': false,
              });
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}