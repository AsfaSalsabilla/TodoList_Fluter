import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/colors.dart';
import '../model/todo.dart';
import 'home.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final todoBox = Hive.box<ToDo>('todoBox');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        backgroundColor: tdBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ValueListenableBuilder(
          valueListenable: todoBox.listenable(),
          builder: (context, Box<ToDo> box, _) {
            int totalTasks = box.length;
            int completedTasks =
                box.values.where((todo) => todo.isDone).length;
            double completionPercentage =
                totalTasks > 0 ? (completedTasks / totalTasks) * 100 : 0;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tema',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SwitchListTile(
                  title: const Text('Mode Gelap'),
                  value: isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      isDarkMode = value;
                      // Theme logic bisa ditambahkan nanti
                    });
                  },
                  activeColor: tdBlue,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Statistik Tugas',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ListTile(
                  title: const Text('Tugas Selesai'),
                  trailing: Text('$completedTasks'),
                ),
                ListTile(
                  title: const Text('Total Tugas'),
                  trailing: Text('$totalTasks'),
                ),
                LinearProgressIndicator(
                  value: completionPercentage / 100,
                  backgroundColor: tdGrey,
                  color: tdBlue,
                ),
                const SizedBox(height: 5),
                Text(
                  '${completionPercentage.toStringAsFixed(1)}% Selesai',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style:
                      ElevatedButton.styleFrom(backgroundColor: tdRed),
                  child: const Text('Kembali'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
