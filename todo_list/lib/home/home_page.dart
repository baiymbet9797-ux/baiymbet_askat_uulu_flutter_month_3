import 'package:flutter/material.dart';
import 'package:todo_list/add/add_page.dart';
import 'package:todo_list/settings/settings_cubit.dart';
import 'package:todo_list/settings/settings_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Map<String, dynamic>> _tasks = [];

  void _onAddTap() async {
    final String? newTaskTitle = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AddPage(title: 'Новая задача'),
      ),
    );

    if (newTaskTitle != null && newTaskTitle.trim().isNotEmpty) {
      final now = DateTime.now();
      final formattedDate =
          '${now.day.toString().padLeft(2, '0')}.${now.month.toString().padLeft(2, '0')}.${now.year.toString().substring(2)}';

      // Сохраняем задачу в список и обновляем экран
      setState(() {
        _tasks.add({
          'title': newTaskTitle.trim(),
          'isDone': false,
          'time': formattedDate,
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(widget.title),
        actions: [IconButton(
          onPressed: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => SettingsPage()));
          },
          icon: Icon(Icons.settings, size: 36),
        ),]
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: ListView.separated(
          itemCount: _tasks.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final task = _tasks[index];
            final bool isDone = task['isDone'];

            return Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.lightBlueAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: isDone,

                    activeColor: Colors.white,
                    checkColor: Colors.blue,

                    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.white;
                      }
                      return Colors.white;
                    }),
                    onChanged: (value) {
                      setState(() {
                        task['isDone'] = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      task['title'],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        decoration: isDone ? TextDecoration.lineThrough : null,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    task['time'],
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: _onAddTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text('Добавить задачу', style: TextStyle(fontSize: 16)),
            ),
          ),
        ),
      ),
    );
  }
}
